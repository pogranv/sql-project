-- Найти менеджеров и сосчитать всех их подчиненных на всю глубину иерархии

WITH RECURSIVE Subtree AS (
    -- Берем каждую связь "прямой начальник -> руководитель" как старт
    SELECT ManagerID AS StartManager, EmployeeID AS Descendant
    FROM Employees
    WHERE ManagerID IS NOT NULL
    
    UNION ALL
    
    -- Рекурсивно спускаемся вниз, пробрасывая StartManager (начального руководителя)
    SELECT s.StartManager, e.EmployeeID
    FROM Subtree s
    JOIN Employees e ON s.Descendant = e.ManagerID
),
SubordinateCounts AS (
    -- Группируем по руководителю для получения числа всех подчиненных (прямых и косвенных)
    SELECT StartManager, COUNT(Descendant) AS TotalSubordinates
    FROM Subtree
    GROUP BY StartManager
)
SELECT 
    e.EmployeeID,
    e.Name AS EmployeeName,
    e.ManagerID,
    d.DepartmentName,
    r.RoleName,
    STRING_AGG(DISTINCT p.ProjectName, ', ' ORDER BY p.ProjectName) AS ProjectNames,
    STRING_AGG(DISTINCT t.TaskName, ', ' ORDER BY t.TaskName) AS TaskNames,
    sc.TotalSubordinates
FROM Employees e
-- Оставляем только тех, кто имеет роль "менеджер"
JOIN Roles r ON e.RoleID = r.RoleID AND r.RoleName = 'Менеджер'
-- INNER JOIN оставит только тех менеджеров, у которых число подчиненных > 0
JOIN SubordinateCounts sc ON e.EmployeeID = sc.StartManager
LEFT JOIN Departments d ON e.DepartmentID = d.DepartmentID
LEFT JOIN Projects p ON e.DepartmentID = p.DepartmentID
LEFT JOIN Tasks t ON e.EmployeeID = t.AssignedTo
GROUP BY 
    e.EmployeeID, e.Name, e.ManagerID, d.DepartmentName, r.RoleName, sc.TotalSubordinates
ORDER BY e.Name ASC;
