// pam_touchid: Touch ID for sudo, asked for directly through LocalAuthentication.
//
// Apple's pam_tid.so hands off to the system authorization dialog
// (SecurityAgent), which on this Mac mini with a Touch ID Magic Keyboard
// offers only a password field and never starts the sensor. A direct
// LAContext request (the same one apps use) does work, so this module makes
// that request instead.
//
// It only ever adds a way in, never removes one: it returns PAM_SUCCESS on a
// fingerprint match and PAM_IGNORE in every other case (cancel, timeout, no
// sensor, SSH, authenticating someone else), so the password still works.
//
// Built and installed by system/install.sh.

#import <Foundation/Foundation.h>
#import <LocalAuthentication/LocalAuthentication.h>
#include <Security/AuthSession.h>
#include <security/pam_appl.h>
#include <security/pam_modules.h>
#include <pwd.h>
#include <unistd.h>

// How long the Touch ID prompt waits before falling back to the password.
static const int64_t kTimeoutSeconds = 60;

// Shows the Touch ID prompt; YES only on a fingerprint match.
static BOOL touch_id_matches(void) {
  @autoreleasepool {
    LAContext *context = [[LAContext alloc] init];
    if (![context canEvaluatePolicy:LAPolicyDeviceOwnerAuthenticationWithBiometrics error:NULL]) {
      return NO;
    }

    __block BOOL matched = NO;
    dispatch_semaphore_t done = dispatch_semaphore_create(0);
    [context evaluatePolicy:LAPolicyDeviceOwnerAuthenticationWithBiometrics
            localizedReason:@"run a command as administrator"
                      reply:^(BOOL success, NSError *error) {
                        matched = success;
                        dispatch_semaphore_signal(done);
                      }];

    if (dispatch_semaphore_wait(done, dispatch_time(DISPATCH_TIME_NOW, kTimeoutSeconds * NSEC_PER_SEC)) != 0) {
      [context invalidate];  // dismiss the prompt, then fall back to the password
      return NO;
    }
    return matched;
  }
}

PAM_EXTERN int pam_sm_authenticate(pam_handle_t *pamh, int flags, int argc, const char **argv) {
  const char *user = NULL;
  if (pam_get_user(pamh, &user, NULL) != PAM_SUCCESS || user == NULL) return PAM_IGNORE;

  // Only when you're proving it's you: the user being authenticated must be
  // the one who ran the command (sudo records them as PAM_RUSER; its real uid
  // is already root by now, so getuid() can't tell us). Not for targetpw
  // setups, `su otheruser`, and so on; those keep using the password.
  const void *ruser = NULL;
  if (pam_get_item(pamh, PAM_RUSER, &ruser) != PAM_SUCCESS || ruser == NULL ||
      strcmp((const char *)ruser, user) != 0) {
    return PAM_IGNORE;
  }
  struct passwd *pw = getpwnam(user);
  if (pw == NULL) return PAM_IGNORE;

  // Only in a session at this Mac's screen. Over SSH the prompt would appear
  // on a display nobody may be looking at, so SSH keeps using the password.
  SecuritySessionId session;
  SessionAttributeBits attrs;
  if (SessionGetInfo(callerSecuritySession, &session, &attrs) != errSessionSuccess ||
      !(attrs & sessionHasGraphicAccess)) {
    return PAM_IGNORE;
  }

  // sudo runs this as root, and Touch ID checks the fingerprints of whoever
  // asks: root has none. So ask as you, then switch straight back.
  uid_t saved_euid = geteuid();
  if (saved_euid != pw->pw_uid && seteuid(pw->pw_uid) != 0) return PAM_IGNORE;
  BOOL matched = touch_id_matches();
  if (seteuid(saved_euid) != 0) return PAM_AUTH_ERR;  // couldn't get root back: fail safe
  return matched ? PAM_SUCCESS : PAM_IGNORE;
}

PAM_EXTERN int pam_sm_setcred(pam_handle_t *pamh, int flags, int argc, const char **argv) {
  return PAM_SUCCESS;
}
