<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>게시판 글 등록</title>

    <!-- jQuery -->
    <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>

    <script>
    var extList = [];
    
  //✅ 페이지 로드 시 리스트 조회
    $(document).ready(function () {
    	<c:forEach var="item" items="${extList}">
	        extList.push("${item.extName}");
	    </c:forEach>
    });
    
        // 확장자 관리 팝업 오픈
        function openExtPopup() {
            var url = "/extension/extmanage_pop";   // 👉 컨트롤러에서 이 URL로 매핑해줘
            var name = "extPopup";
            var option = "width=500,height=400,top=100,left=100,scrollbars=yes";

            window.open(url, name, option);
        }

        $(function () {

            // 파일 선택 시 확장자 체크
            $("#file").on("change", function () {
                var fileName = $(this).val().toLowerCase();

                if (fileName === "") return;

                var ext = fileName.substring(fileName.lastIndexOf(".") + 1);
                var blockExt = extList;
                
                if ($.inArray(ext, blockExt) !== -1) {
                    alert("해당 확장자는 업로드가 불가능합니다: " + ext);
                    $(this).val("");
                }
            });

            // 폼 submit 시에도 한 번 더 체크
            $("#boardForm").on("submit", function () {

                var fileName = $("#file").val();

                if (fileName !== "") {
                    var ext = fileName.substring(fileName.lastIndexOf(".") + 1).toLowerCase();
                    var blockExt = extList;

                    if ($.inArray(ext, blockExt) !== -1) {
                        alert("해당 확장자는 업로드가 불가능합니다: " + ext);
                        $(this).val("");
                    }
                }

                return true;
            });

        });
        
        function setExtList(){
        	$.ajax({
                url: "/attach/selectextlist",
                type: "POST",
                dataType: "json",
                success: function (res) {
                    if (res.result === "SUCCESS") {
                    	// extList 배열 새로 채우는 로직
                        extList = [];
                        if (res.extList && res.extList.length > 0) {
                            for (var i = 0; i < res.extList.length; i++) {
                                extList.push(res.extList[i].extName);
                            }
                            
                            console.log(extList);
                        }
                    } else {
                        alert(res.message || "조회에 실패했습니다.");
                    }
                },
                error: function () {
                    alert("서버 오류로 조회에 실패했습니다.");
                }
            });
        }
    </script>

    <style>
        body {
            font-family: Arial, sans-serif;
        }
        .board-wrap {
            width: 600px;
            margin: 50px auto;
        }
        table {
            width: 100%;
            border-collapse: collapse;
        }
        th, td {
            border: 1px solid #ddd;
            padding: 10px;
        }
        th {
            background: #f5f5f5;
            text-align: left;
            width: 120px;
        }
        .btn-area {
            text-align: center;
            margin-top: 20px;
        }
        .btn-area button {
            padding: 8px 20px;
            margin: 0 5px;
        }
        .file-row-btns {
            margin-top: 5px;
        }
    </style>
</head>
<body>

<div class="board-wrap">
    <h2>파일 확장자 차단</h2>

    <form id="boardForm" action="/board/save" method="post" enctype="multipart/form-data">
        <table>
        	<tr>
        		<td colspan="2">
        			업로드 제한 확장자 : 
        			<c:forEach var="item" items="${extList}">
		                ${item.extName}
		            </c:forEach>
        		</td>
        	</tr>
            <tr>
                <th>첨부파일</th>
                <td>
                    <input type="file" name="file" id="file"><br>
                    <!-- ✅ 확장자 관리 팝업 버튼 -->
                    <div class="file-row-btns">
                        <button type="button" onclick="openExtPopup()">확장자 관리</button>
                    </div>
                </td>
            </tr>
        </table>
    </form>
</div>

</body>
</html>
