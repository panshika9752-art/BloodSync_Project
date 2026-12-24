<%@page import="java.util.List"%>
<%@page import="in.bloodsync.pojo.BloodDonorPojo"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%
List<BloodDonorPojo> donors = (List<BloodDonorPojo>) request.getAttribute("donorList");

String status = (String) request.getAttribute("status");
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Manage Donors</title>

<link rel="stylesheet"
	href="<%=request.getContextPath()%>/css/styles.css">

</head>

<body>

	<header>

		<h1>Manage Donors</h1>

		<%@ include file="navbar.jsp"%>

	</header>

	<section class="content">

		<h2>Registered Donors</h2>

		<%
		if ("success".equals(status)) {
		%>

		<p style="color: green;">Operation completed successfully.</p>

		<%
		} else if ("failed".equals(status)) {
		%>

		<p style="color: red;">Operation failed.</p>

		<%
		}
		%>

		<table>

			<thead>

				<tr>

					<th>ID</th>
					<th>Name</th>
					<th>Blood Type</th>
					<th>City</th>
					<th>Contact</th>
					<th>Blood Units</th>
					<th>Actions</th>

				</tr>

			</thead>

			<tbody>

				<%
				if (donors != null && !donors.isEmpty()) {

					for (BloodDonorPojo donor : donors) {
				%>

				<tr>

					<td><%=donor.getDonorId()%></td>
					<td><%=donor.getName()%></td>
					<td><%=donor.getBloodType()%></td>
					<td><%=donor.getCity()%></td>
					<td><%=donor.getContact()%></td>

					<td>

						<form action="<%=request.getContextPath()%>/ManageDonors"
							method="post">

							<input type="hidden" name="action" value="update"> <input
								type="hidden" name="id" value="<%=donor.getDonorId()%>">

							<input type="number" name="unit"
								value="<%=donor.getBloodUnit()%>" min="0" required>

							<button type="submit">Update</button>

						</form>

					</td>

					<td>

						<form action="<%=request.getContextPath()%>/ManageDonors"
							method="post"
							onsubmit="return confirm('Are you sure you want to delete this donor?');">

							<input type="hidden" name="action" value="delete"> <input
								type="hidden" name="id" value="<%=donor.getDonorId()%>">

							<button type="submit">Delete</button>

						</form>

					</td>

				</tr>

				<%
				}
				} else {
				%>

				<tr>

					<td colspan="7" style="text-align: center;">No donors found.</td>

				</tr>

				<%
				}
				%>

			</tbody>

		</table>

	</section>

</body>

</html>