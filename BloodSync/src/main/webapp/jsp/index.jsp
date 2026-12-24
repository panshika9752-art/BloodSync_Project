<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title><%=application.getInitParameter("appName")%> - Blood Bank Management System</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/styles.css" />
  </head>
  <body>
    <header>
      <h1><%=application.getInitParameter("appName")%> Application</h1>
      <br />
      <hr />
      <nav>
        <ul>
          <li><a href="donor_register.jsp">Become a Donor</a></li>
          <li><a href="hospital_request.jsp">Request Blood</a></li>
          <li><a href="admin/admin_login.jsp">Admin</a></li>
        </ul>
      </nav>
    </header>

    <section class="hero">
      <h2>Save a Life, Donate Blood</h2>
      <p>Your blood donation can give someone a second chance at life.</p>
      <a href="donor_register.jsp" class="btn">Become a Donor</a>
    </section>
    <br />
    <section>
      <h2>Why Donate Blood?</h2>
      <br />
      <p>
        Every two seconds, someone needs blood. Your donation can help
        hospitals, emergency cases, and individuals in need.
      </p>
    </section>

    	<%@ include file="/jsp/footer.jsp"%>
  </body>
</html>
