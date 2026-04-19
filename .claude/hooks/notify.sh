#!/bin/bash
# Notification hook
# 显示通知（Windows PowerShell）

# Windows 通知
if command -v powershell &> /dev/null; then
  powershell -Command "
    [Windows.UI.Notifications.ToastNotificationManager, Windows.UI.Notifications, ContentType = WindowsRuntime] | Out-Null
    [Windows.Data.Xml.Dom.XmlDocument, Windows.Data.Xml.Dom.XmlDocument, ContentType = WindowsRuntime] | Out-Null
    \$template = @'
    <toast>
      <visual>
        <binding template='ToastGeneric'>
          <text>AI Drama Studio</text>
          <text>$2</text>
        </binding>
      </visual>
    </toast>
    '@
    \$xml = New-Object Windows.Data.Xml.Dom.XmlDocument
    \$xml.LoadXml(\$template)
    \$toast = New-Object Windows.UI.Notifications.ToastNotification \$xml
    [Windows.UI.Notifications.ToastNotificationManager]::CreateToastNotifier('AI Drama Studio').Show(\$toast)
  " 2>/dev/null || true
fi

exit 0