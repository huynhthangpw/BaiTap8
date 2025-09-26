<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ include file="/common/taglib.jsp"%>
<!DOCTYPE html>
<html>
<head>
    <title>Ajax Category</title>
</head>
<body>
<div class="container">
    <h3>Danh sách Category</h3>
    <button class="btn btn-success" onclick="showCreateNewCategoryModal()">Thêm Category</button>

    <table class="table table-bordered mt-3">
        <thead>
        <tr>
            <th>ID</th>
            <th>Icon</th>
            <th>Name</th>
            <th>Action</th>
        </tr>
        </thead>
        <tbody id="categoryTable"></tbody>
    </table>
</div>

<!-- Modal Thêm -->
<div class="modal fade" id="createCategoryModal">
    <div class="modal-dialog">
        <div class="modal-content">
            <form id="addCategory" enctype="multipart/form-data">
                <div class="modal-body">
                    <input type="text" class="form-control" name="categoryName" placeholder="Tên category">
                    <input type="file" class="form-control mt-2" name="icon">
                </div>
                <div class="modal-footer">
                    <button type="submit" class="btn btn-primary">Thêm</button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- Modal Sửa -->
<div class="modal fade" id="updateCategoryModal">
    <div class="modal-dialog">
        <div class="modal-content">
            <form id="updateCategory" enctype="multipart/form-data">
                <div class="modal-body">
                    <input type="hidden" name="categoryId" id="categoryId_up">
                    <input type="text" class="form-control" id="categoryName_up" name="categoryName">
                    <input type="file" class="form-control mt-2" name="icon">
                </div>
                <div class="modal-footer">
                    <button type="submit" class="btn btn-warning">Cập nhật</button>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
// Load category
$(document).ready(function() {
    loadCategory();
});

function loadCategory() {
    $.getJSON(contextPath + '/api/category', function(data) {
        let rows = [];
        $.each(data, function(i, cate) {
            rows.push('<tr>');
            rows.push('<td>'+ cate.categoryId +'</td>');
            rows.push('<td><img src="/admin/categories/images/'+ cate.icon +'" width="70"></td>');
            rows.push('<td>'+ cate.categoryName +'</td>');
            rows.push('<td>'
                + '<button class="btn btn-warning btn-sm" onclick="editCategory('+ cate.categoryId +', \''+ cate.categoryName +'\', \''+ cate.icon +'\')">Sửa</button> '
                + '<button class="btn btn-danger btn-sm" onclick="deleteCategory('+ cate.categoryId +')">Xóa</button>'
                + '</td>');
            rows.push('</tr>');
        });
        $('#categoryTable').html(rows.join(''));
    });
}

// Thêm
$("form#addCategory").submit(function(e) {
    e.preventDefault();
    $.ajax({
        url: contextPath + '/api/category/addCategory',
        type: 'POST',
        data: new FormData(this),
        success: function() { location.reload(); },
        cache: false, contentType: false, processData: false
    });
});
function showCreateNewCategoryModal(){
    $('#createCategoryModal').modal('show');
}

// Sửa
function editCategory(id, name, icon) {
    $('#categoryId_up').val(id);
    $('#categoryName_up').val(name);
    $('#updateCategoryModal').modal('show');
}
$("form#updateCategory").submit(function(e) {
    e.preventDefault();
    $.ajax({
        url: contextPath + '/api/category/updateCategory',
        type: 'PUT',
        data: new FormData(this),
        success: function() { location.reload(); },
        cache: false, contentType: false, processData: false
    });
});

// Xóa
function deleteCategory(id) {
    if (confirm("Bạn có chắc chắn muốn xóa?")) {
        $.ajax({
            type: "DELETE",
            url: contextPath + '/api/category/deleteCategory?categoryId=' + id,
            success: function() { location.reload(); }
        });
    }
}
</script>
</body>
</html>
