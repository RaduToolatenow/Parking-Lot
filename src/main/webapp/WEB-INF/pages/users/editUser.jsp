<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib prefix="t" tagdir="/WEB-INF/tags" %>
<%@taglib prefix="c" uri="jakarta.tags.core" %>

<t:pageTemplate pageTitle="Edit User">
    <h1>Edit User</h1>
    <form class="needs-validation" novalidate method="POST"
          action="${pageContext.request.contextPath}/EditUser">

        <div class="row">
            <div class="col-md-6 mb-3">
                <label for="username">Username</label>
                <input type="text" class="form-control" id="username"
                       name="username" value="${user.username}" required>
                <div class="invalid-feedback">Username is required.</div>
            </div>
        </div>

        <div class="row">
            <div class="col-md-6 mb-3">
                <label for="email">Email</label>
                <input type="email" class="form-control" id="email"
                       name="email" value="${user.email}" required>
                <div class="invalid-feedback">A valid email is required.</div>
            </div>
        </div>

        <div class="row">
            <div class="col-md-6 mb-3">
                <label for="password">Password</label>
                <input type="password" class="form-control" id="password"
                       name="password" value="" placeholder="Leave empty to keep current password">
            </div>
        </div>

        <div class="row">
            <div class="col-md-6 mb-3">
                <label for="user_groups">Groups</label>
                <select class="form-select" id="user_groups" name="user_groups" multiple>
                    <c:forEach var="userGroup" items="${userGroups}">
                        <option value="${userGroup}" ${selectedGroups.contains(userGroup) ? 'selected' : ''}>
                                ${userGroup}
                        </option>
                    </c:forEach>
                </select>
            </div>
        </div>

        <input type="hidden" name="user_id" value="${user.id}"/>
        <hr class="mb-4">
        <button class="btn btn-primary btn-lg" type="submit">Save</button>
    </form>
</t:pageTemplate>