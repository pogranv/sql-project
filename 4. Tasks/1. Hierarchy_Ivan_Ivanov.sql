-- Найти самого сотрудника (ID=1) и всех его подчиненных на всех уровнях вложенности

WITH RECURSIVE EmployeeHierarchy AS (
    -- Базовая часть рекурсии: находим Ивана Иванова
    SELECT 
        EmployeeID, Name, ManagerID, DepartmentID, RoleID
    FROM Employees
    WHERE EmployeeID = 1
    
    UNION ALL
    
    -- Рекурсивный шаг: присоединяем тех, чей ManagerID равен EmployeeID из предыдущего шага
    SELECT 
        e.EmployeeID, e.Name, e.ManagerID, e.DepartmentID, e.RoleID
    FROM Employees e
    INNER JOIN EmployeeHierarchy eh ON e.ManagerID = eh.EmployeeID
)
-- Основной запрос
SELECT 
    eh.EmployeeID,
    eh.Name AS EmployeeName,
    eh.ManagerID,
    d.DepartmentName,
    r.RoleName,
    -- Уникальные названия проектов (так как сотрудники связаны с проектами через отдел)
    STRING_AGG(DISTINCT p.ProjectName, ', ' ORDER BY p.ProjectName) AS ProjectNames,
    -- Уникальные задачи, отсортированные по алфавиту
    STRING_AGG(DISTINCT t.TaskName, ', ' ORDER BY t.TaskName) AS TaskNames
FROM EmployeeHierarchy eh
LEFT JOIN Departments d ON eh.DepartmentID = d.DepartmentID
LEFT JOIN Roles r ON eh.RoleID = r.RoleID
LEFT JOIN Projects p ON eh.DepartmentID = p.DepartmentID
LEFT JOIN Tasks t ON eh.EmployeeID = t.AssignedTo
GROUP BY 
    eh.EmployeeID, 
    eh.Name, 
    eh.ManagerID, 
    d.DepartmentName, 
    r.RoleName
ORDER BY eh.Name ASC;
