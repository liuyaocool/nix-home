import sublime
import sublime_plugin
import subprocess
import os

class OpenFootCommand(sublime_plugin.WindowCommand):
    def run(self):
        folders = self.window.folders()
        if folders:
            project_dir = folders[0]
        else:
            view = self.window.active_view()
            if view and view.file_name():
                project_dir = os.path.dirname(view.file_name())
            else:
                project_dir = os.path.expanduser("~")
        try:
            subprocess.Popen(
                ["foot"],
                cwd=project_dir
            )
        except Exception as e:
            sublime.error_message(str(e))