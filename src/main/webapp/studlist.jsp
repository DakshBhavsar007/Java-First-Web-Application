<?xml version="1.0" encoding="UTF-8" ?>
<%@page import="com.royal.bean.UserBean"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.royal.bean.StudentBean1"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student List</title>

<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background-color: #f4f6f9;
        margin: 0;
        padding: 20px;
    }

    .header {
        width: 100%;
        background: white;
        padding: 15px 30px;
        box-shadow: 0px 2px 10px rgba(0,0,0,0.06);
        display: flex;
        justify-content: space-between;
        align-items: center;
        box-sizing: border-box;
    }

    .welcome-text {
        font-size: 18px;
        font-weight: 600;
        color: #2c3e50;
    }

    .logout-btn {
        background: #ff4d4f;
        color: white;
        padding: 8px 14px;
        text-decoration: none;
        border-radius: 6px;
        font-weight: 600;
        transition: 0.3s;
    }

    .logout-btn:hover {
        background: #d9363e;
    }

    .container {
        width: 95%;
        margin: 40px auto;
    }

    .page-title {
        font-size: 24px;
        font-weight: 600;
        margin-bottom: 20px;
        color: #2c3e50;
    }

    .card {
        background-color: #ffffff;
        border-radius: 8px;
        padding: 20px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.08);
        overflow-x: auto;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        min-width: 1000px;
    }

    thead {
        background-color: #2c3e50;
        color: #ffffff;
    }

    th, td {
        padding: 12px 14px;
        text-align: center;
        border-bottom: 1px solid #ddd;
        font-size: 14px;
    }

    th {
        text-transform: uppercase;
        font-size: 13px;
        letter-spacing: 0.5px;
    }

    tbody tr:hover {
        background-color: #f1f5ff;
        transition: background-color 0.3s;
    }

    .action-btn {
        text-decoration: none;
        padding: 6px 12px;
        border-radius: 4px;
        font-size: 13px;
        font-weight: 500;
        margin: 0 3px;
        display: inline-block;
    }

    td.action-cell {
        white-space: nowrap;
    }

    .edit-btn {
        background-color: #3498db;
        color: #fff;
    }

    .edit-btn:hover {
        background-color: #2980b9;
    }

    .delete-btn {
        background-color: #e74c3c;
        color: #fff;
    }

    .delete-btn:hover {
        background-color: #c0392b;
    }

    /* ===== PAGINATION STYLES ===== */
    .pagination-wrapper {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-top: 20px;
        flex-wrap: wrap;
        gap: 10px;
    }

    .pagination-info {
        font-size: 14px;
        color: #555;
    }

    .pagination {
        display: flex;
        gap: 6px;
        align-items: center;
    }

    .pagination a, .pagination span {
        display: inline-block;
        padding: 7px 13px;
        border-radius: 5px;
        font-size: 14px;
        font-weight: 500;
        text-decoration: none;
        border: 1px solid #ddd;
        color: #2c3e50;
        background: #fff;
        transition: all 0.2s;
    }

    .pagination a:hover {
        background-color: #2c3e50;
        color: #fff;
        border-color: #2c3e50;
    }

    .pagination .active {
        background-color: #2c3e50;
        color: #fff;
        border-color: #2c3e50;
        cursor: default;
    }

    .pagination .disabled {
        color: #aaa;
        cursor: not-allowed;
        pointer-events: none;
        background: #f9f9f9;
    }

    /* ===== Page Size Selector ===== */
    .page-size-form {
        display: flex;
        align-items: center;
        gap: 8px;
        font-size: 14px;
        color: #555;
    }

    .page-size-form select {
        padding: 6px 10px;
        border: 1px solid #ddd;
        border-radius: 5px;
        font-size: 14px;
        color: #2c3e50;
        cursor: pointer;
        background: #fff;
    }

    @media (max-width: 768px) {
        th, td {
            font-size: 12px;
            padding: 10px;
        }
        .pagination-wrapper {
            flex-direction: column;
            align-items: flex-start;
        }
    }
</style>
</head>

<body>

<%
    /* ============================================================
       STEP 1: Session check
       ============================================================ */
    UserBean userBean = (UserBean) session.getAttribute("userBean");

    if (userBean == null) {
        request.setAttribute("loginAccess", "<font color='red'>Please login first.</font>");
        request.getRequestDispatcher("login.jsp").forward(request, response);
        return;
    }
%>

<div class="header">
    <div class="welcome-text">Welcome, ${userBean.name}</div>
    <a href="LogoutServlet" class="logout-btn">Logout</a>
</div>

<%
    /* ============================================================
       STEP 2: Get full list from request attribute (set by Servlet)
       ============================================================ */
    ArrayList<StudentBean1> list = (ArrayList<StudentBean1>) request.getAttribute("list");
    if (list == null) {
        list = new ArrayList<StudentBean1>();
    }

    /* ============================================================
       STEP 3: Pagination logic
       ============================================================ */

    // How many records per page (user can change via dropdown; default = 5)
    int recordsPerPage = 5;
    String rppParam = request.getParameter("recordsPerPage");
    if (rppParam != null) {
        try { recordsPerPage = Integer.parseInt(rppParam); } catch (NumberFormatException e) { /* ignore */ }
    }

    // Total records and total pages
    int totalRecords = list.size();
    int totalPages = (int) Math.ceil((double) totalRecords / recordsPerPage);
    if (totalPages == 0) totalPages = 1;

    // Current page (default = 1)
    int currentPage = 1;
    String pageParam = request.getParameter("page");
    if (pageParam != null) {
        try { currentPage = Integer.parseInt(pageParam); } catch (NumberFormatException e) { /* ignore */ }
    }
    if (currentPage < 1) currentPage = 1;
    if (currentPage > totalPages) currentPage = totalPages;

    // Calculate slice indexes
    int fromIndex = (currentPage - 1) * recordsPerPage;
    int toIndex   = Math.min(fromIndex + recordsPerPage, totalRecords);

    // Sub-list for current page
    ArrayList<StudentBean1> pageList = new ArrayList<StudentBean1>(list.subList(fromIndex, toIndex));

    // Range shown (e.g. "Showing 6 – 10 of 23 records")
    int showFrom = totalRecords == 0 ? 0 : fromIndex + 1;
    int showTo   = toIndex;
%>

<div class="container">

    <div class="page-title">Student Records</div>

    <div class="card">
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Full Name</th>
                    <th>Age</th>
                    <th>Course</th>
                    <th>Gender</th>
                    <th>Hobbies</th>
                    <th>DOB</th>
                    <th>Email</th>
                    <th>Mobile</th>
                    <th>Address</th>
                    <th>Action</th>
                </tr>
            </thead>

            <tbody>
            <%
                if (!pageList.isEmpty()) {
                    for (StudentBean1 s : pageList) {
            %>
                <tr>
                    <td><%= s.getId() %></td>
                    <td><%= s.getFullname() %></td>
                    <td><%= s.getAge() %></td>
                    <td><%= s.getCourse() %></td>
                    <td><%= s.getGender() %></td>
                    <td><%= s.getHobbiesStr() %></td>
                    <td><%= s.getDob() %></td>
                    <td><%= s.getEmail() %></td>
                    <td><%= s.getMobile() %></td>
                    <td><%= s.getAddress() %></td>
                    <td class="action-cell">
                        <a href="EditStudentServlet?id=<%= s.getId() %>" class="action-btn edit-btn">Edit</a>
                        <a href="DeleteStudentServlet?id=<%= s.getId() %>"
                           class="action-btn delete-btn"
                           onclick="return confirm('Are you sure you want to delete this record?');">
                           Delete
                        </a>
                    </td>
                </tr>
            <%
                    }
                } else {
            %>
                <tr>
                    <td colspan="11">No student records found.</td>
                </tr>
            <%
                }
            %>
            </tbody>
        </table>

        <!-- ===== PAGINATION CONTROLS ===== -->
        <div class="pagination-wrapper">

            <!-- Left: Showing X – Y of Z records -->
            <div class="pagination-info">
                Showing <%= showFrom %> &ndash; <%= showTo %> of <%= totalRecords %> records
            </div>

            <!-- Center: Page number buttons -->
            <div class="pagination">

                <!-- Previous button -->
                <%  if (currentPage <= 1) { %>
                    <span class="disabled">&laquo; Prev</span>
                <% } else { %>
                    <a href="ListStudentServlet?page=<%= currentPage - 1 %>&recordsPerPage=<%= recordsPerPage %>">&laquo; Prev</a>
                <% } %>

                <%
                    // Show at most 5 page numbers, centered around current page
                    int startPage = Math.max(1, currentPage - 2);
                    int endPage   = Math.min(totalPages, startPage + 4);
                    // Adjust startPage if near the end
                    startPage = Math.max(1, endPage - 4);

                    for (int i = startPage; i <= endPage; i++) {
                        if (i == currentPage) {
                %>
                    <span class="active"><%= i %></span>
                <%      } else { %>
                    <a href="ListStudentServlet?page=<%= i %>&recordsPerPage=<%= recordsPerPage %>"><%= i %></a>
                <%      }
                    }
                %>

                <!-- Next button -->
                <% if (currentPage >= totalPages) { %>
                    <span class="disabled">Next &raquo;</span>
                <% } else { %>
                    <a href="ListStudentServlet?page=<%= currentPage + 1 %>&recordsPerPage=<%= recordsPerPage %>">Next &raquo;</a>
                <% } %>

            </div>

            <!-- Right: Records-per-page selector -->
            <div class="page-size-form">
                Rows per page:
                <select onchange="changePageSize(this.value)">
                    <option value="5"  <%= recordsPerPage == 5  ? "selected" : "" %>>5</option>
                    <option value="10" <%= recordsPerPage == 10 ? "selected" : "" %>>10</option>
                    <option value="25" <%= recordsPerPage == 25 ? "selected" : "" %>>25</option>
                    <option value="50" <%= recordsPerPage == 50 ? "selected" : "" %>>50</option>
                </select>
            </div>

        </div>
        <!-- ===== END PAGINATION ===== -->

    </div><!-- /.card -->
</div><!-- /.container -->

<script>
    // When user changes rows-per-page, go back to page 1
    function changePageSize(size) {
        window.location.href = "ListStudentServlet?page=1&recordsPerPage=" + size;
    }
</script>

</body>
</html>
