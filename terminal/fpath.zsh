# add each enabled topic folder to fpath so that they can add functions and completion scripts
for topic_folder ($ZSH/${^dotfiles_topics}) if [ -d $topic_folder ]; then fpath=($topic_folder $fpath); fi;
