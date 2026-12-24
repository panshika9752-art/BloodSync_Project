<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Login</title>

<link rel="stylesheet"
	href="<%=request.getContextPath()%>/css/styles.css">
</head>

<body>

	<header>
		<h1>Admin Login</h1>
	</header>

	<section class="form-container">

		<form action="<%=request.getContextPath()%>/AdminLoginServlet"
			method="post">

			<label for="email">Admin Email:</label> <input type="email"
				id="email" name="email" required> <label for="password">Password:</label>
			<input type="password" id="password" name="password" required>

			<%
			String status = (String) request.getAttribute("status");

			if ("failed".equals(status)) {
			%>

			<p style="color: red;">Invalid email or password!</p>

			<%
			}
			%>

			<button type="submit">Login</button>

		</form>

	</section>

</body>
</html>