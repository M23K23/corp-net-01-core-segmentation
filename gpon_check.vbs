Sub Main
    Dim choice, iface, onu, full_iface, port_num, menu

    ' Текст меню
    menu = "Виберіть команду для OLT:" & vbCrLf & vbCrLf & _
           "1 - ЗАГАЛЬНА ПЕРЕВІРКА ONU (команди 1-4 разом)" & vbCrLf & _
           "2 - Інформація про ONU (onu-information)" & vbCrLf & _
           "3 - MAC-адреси на ONU" & vbCrLf & _
           "4 - Рівень сигналу (optical-transceiver-diagnosis)" & vbCrLf & _
           "5 - Стан порту ONU (port state)" & vbCrLf & _
           "6 - Активні ONU на порту (active-onu)" & vbCrLf & _
           "7 - Неактивні ONU на порту (inactive-onu)"

    choice = InputBox(menu, "GPON Меню перевірки", "1")
    
    ' Якщо натиснули "Скасувати" або нічого не ввели
    If choice = "" Then Exit Sub

    Select Case choice
        Case "1" ' Загальна перевірка (команди 1-4)
            iface = InputBox("Введіть інтерфейс (наприклад: gpon0/0/2):", "Загальна перевірка", "gpon0/0/")
            If iface = "" Then Exit Sub
            onu = InputBox("Введіть номер ONU (наприклад: 1 або 3):", "Номер ONU", "")
            If onu = "" Then Exit Sub
            
            port_num = InputBox("Введіть номер порту на ONU (зазвичай 1):", "Порт ONU", "1")
            If port_num = "" Then port_num = "1"

            xsh.Screen.Send "show gpon onu-information interface " & iface & " " & onu & vbCr
            xsh.Session.Sleep 300
            xsh.Screen.Send "show mac address-table interface " & iface & ":" & onu & vbCr
            xsh.Session.Sleep 300
            xsh.Screen.Send "show gpon interface " & iface & ":" & onu & " onu optical-transceiver-diagnosis" & vbCr
            xsh.Session.Sleep 300
            xsh.Screen.Send "show gpon interface " & iface & ":" & onu & " onu port " & port_num & " state" & vbCr

        Case "2" ' onu-information
            iface = InputBox("Введіть інтерфейс (наприклад: gpon0/0/2):", "Інтерфейс", "gpon0/0/")
            If iface = "" Then Exit Sub
            onu = InputBox("Введіть номер ONU (наприклад: 3):", "Номер ONU", "")
            If onu = "" Then Exit Sub
            xsh.Screen.Send "show gpon onu-information interface " & iface & " " & onu & vbCr

        Case "3" ' mac address-table
            full_iface = InputBox("Введіть інтерфейс:ONU (наприклад: gpon0/0/2:1):", "MAC-адреси", "gpon0/0/")
            If full_iface = "" Then Exit Sub
            xsh.Screen.Send "show mac address-table interface " & full_iface & vbCr

        Case "4" ' optical-transceiver-diagnosis
            full_iface = InputBox("Введіть інтерфейс:ONU (наприклад: gpon0/0/2:1):", "Сигнали (DDM)", "gpon0/0/")
            If full_iface = "" Then Exit Sub
            xsh.Screen.Send "show gpon interface " & full_iface & " onu optical-transceiver-diagnosis" & vbCr

        Case "5" ' onu port state
            full_iface = InputBox("Введіть інтерфейс:ONU (наприклад: gpon0/0/2:1):", "Стан порту ONU", "gpon0/0/")
            If full_iface = "" Then Exit Sub
            port_num = InputBox("Введіть номер порту на ONU:", "Номер порту", "1")
            If port_num = "" Then port_num = "1"
            xsh.Screen.Send "show gpon interface " & full_iface & " onu port " & port_num & " state" & vbCr

        Case "6" ' active-onu
            iface = InputBox("Введіть інтерфейс (наприклад: gpon0/0/2):", "Активні ONU", "gpon0/0/")
            If iface = "" Then Exit Sub
            xsh.Screen.Send "show gpon active-onu interface " & iface & vbCr

        Case "7" ' inactive-onu
            iface = InputBox("Введіть інтерфейс (наприклад: gpon0/0/2):", "Неактивні ONU", "gpon0/0/")
            If iface = "" Then Exit Sub
            xsh.Screen.Send "show gpon inactive-onu interface " & iface & vbCr

        Case Else
            MsgBox "Невірний вибір! Введіть цифру від 1 до 7.", 48, "Помилка"
    End Select
End Sub