#!/usr/bin/env zsh

function install_linkler() {
  # Installs Linkler’s macOS app into /Applications.
  # See https://github.com/jimratliff/linkler
  #
  # To update the version, change both pinned_tag and zip_filename

  report_start_phase_standard

  local app_name="Linkler.app"
  local repo_slug="jimratliff/linkler"
  local pinned_tag="v1.0.1"
  local zip_filename="Linkler-1.0.1.zip"
  local applications_dir="/Applications"
  local bundle_id="$BUNDLE_ID_LINKLER"     # com.virtualperfection.linkler

  # Memorialize whether Linkler was already running
  local linkler_was_running=false
  if app_is_running "$bundle_id"; then
    linkler_was_running=true
  fi

  install_bundle_from_github_zip \
    "$app_name" \
    "$repo_slug" \
    "$pinned_tag" \
    "$zip_filename" \
    "$applications_dir" \
    "$bundle_id"

  # Relaunch Linkler if it had already been running, just in case it got upgraded
  # (which would have quit Linkler).
  if [[ "$linkler_was_running" == true ]]; then
    report_action_taken "Linkler was running before potential upgrade; relaunching ${bundle_id}"
    # Launch in background; fall back without -j if needed.
    open -gj -b "$bundle_id" 2>/dev/null || open -g -b "$bundle_id"
    success_or_not
  fi

  report_end_phase_standard
}
