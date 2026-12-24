<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.Map"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Admin Dashboard</title>

<link rel="stylesheet"
	href="<%=request.getContextPath()%>/css/styles.css">

</head>

<body>

	<header>

		<h1>Admin Dashboard</h1>

		<%@ include file="navbar.jsp"%>

	</header>

	<br>

	<%
	Map<String, Integer> stats = (Map<String, Integer>) request.getAttribute("stats");
	%>

	<section class="dashboard">

		<div class="card">

			<h2>Total Donors</h2>

			<p id="donorCount">
				<%=stats != null ? stats.get("total_donors") : "0"%>
			</p>

		</div>

		<div class="card">

			<h2>Pending Blood Requests</h2>

			<p id="requestCount">
				<%=stats != null ? stats.get("blood_request") : "0"%>
			</p>

		</div>

		<div class="card">

			<h2>Blood Stock Available</h2>

			<p id="bloodStock">
				<%=stats != null ? stats.get("stock_units") : "0"%>
			</p>

		</div>

	</section>

	<%@ include file="/jsp/footer.jsp"%>

	<script
		src="<%=request.getContextPath()%>/Javascript/admin_dashboard.js"></script>

</body>
</html>