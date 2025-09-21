section .note.GNU-stack,"",@progbits
section .text
global increment_time

increment_time:
    push ebp
    mov ebp, esp
    push ebx                      ; Сохраняем ebx, так как будем его использовать
    push esi                      ; Сохраняем esi
    push edi                      ; Сохраняем edi

    ; Получаем указатели на параметры
    mov eax, [ebp+8]             ; H - указатель на часы
    mov ebx, [ebp+12]            ; M - указатель на минуты
    mov ecx, [ebp+16]            ; S - указатель на секунды

    ; Увеличиваем секунды
    mov dl, [ecx]
    inc dl
    mov [ecx], dl
    cmp dl, 60
    jb done

    ; Обнуляем секунды и увеличиваем минуты
    mov byte [ecx], 0
    mov dl, [ebx]
    inc dl
    mov [ebx], dl
    cmp dl, 60
    jb done

    ; Обнуляем минуты и увеличиваем часы
    mov byte [ebx], 0
    mov dl, [eax]
    inc dl
    mov [eax], dl
    cmp dl, 24
    jb done

    ; Обнуляем часы (смена суток)
    mov byte [eax], 0

done:
    pop edi                       ; Восстанавливаем edi
    pop esi                       ; Восстанавливаем esi
    pop ebx                       ; Восстанавливаем ebx
    mov esp, ebp
    pop ebp
    ret
