// Astra Phase 2.1: Windows-familiar layout. Applied once by astra-session-setup.
// Bottom panel, centered Kickoff + taskbar, tray/clock/show-desktop right.
var panels = panels();
for (var i = 0; i < panels.length; i++) { panels[i].remove(); }
var panel = new Panel;
panel.location = "bottom"; panel.height = 48; panel.alignment = "center";
panel.floating = false; panel.opacity = 1.0;
var kickoff = panel.addWidget("org.kde.plasma.kickoff");
kickoff.currentConfigGroup = ["General"];
kickoff.writeConfig("icon", "start-here-kde");
kickoff.writeConfig("favoritesPortedToKAstats", true);
var tasks = panel.addWidget("org.kde.plasma.icontasks");
tasks.currentConfigGroup = ["General"];
tasks.writeConfig("groupingStrategy", 1);      // group by app (Windows-like)
tasks.writeConfig("showOnlyCurrentDesktop", false);
tasks.writeConfig("showOnlyCurrentActivity", true);
tasks.writeConfig("showOnlyCurrentScreen", false);
tasks.writeConfig("launchers", [
  "applications:org.kde.dolphin.desktop",
  "applications:firefox-esr.desktop",
  "applications:org.kde.discover.desktop",
  "applications:astra-welcome.desktop"
].join(","));
panel.addWidget("org.kde.plasma.systemtray");
panel.addWidget("org.kde.plasma.digitalclock");
panel.addWidget("org.kde.plasma.showdesktop");
panel.reloadConfig();
