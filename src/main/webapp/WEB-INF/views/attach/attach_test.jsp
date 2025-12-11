<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>파일 확장자 차단</title>
<style>
    * {
        box-sizing: border-box;
    }

    body {
        font-family: "Segoe UI", Arial, sans-serif;
        background: #f3f4f6;
        margin: 0;
        padding: 0;
    }

    .board-wrap {
        width: 600px;
        margin: 60px auto;
        background: #ffffff;
        border-radius: 12px;
        box-shadow: 0 8px 20px rgba(0, 0, 0, 0.06);
        padding: 24px 28px 28px;
    }

    .board-wrap h2 {
        margin: 0 0 18px;
        font-size: 20px;
        font-weight: 600;
        color: #111827;
        border-bottom: 1px solid #e5e7eb;
        padding-bottom: 10px;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        border-spacing: 0;
        font-size: 14px;
        color: #374151;
    }

    th,
    td {
        border-bottom: 1px solid #e5e7eb;
        padding: 10px 12px;
        vertical-align: middle;
    }

    tr:last-child th,
    tr:last-child td {
        border-bottom: none;
    }

    th {
        background: #f9fafb;
        text-align: left;
        width: 130px;
        font-weight: 600;
        color: #4b5563;
    }

    /* 업로드 제한 확장자 라인 */
    td[colspan="2"] {
        background: #f9fafb;
        font-size: 13px;
        color: #6b7280;
    }

    /* 파일 인풋 꾸미기 */
    input[type="file"] {
        display: inline-block;
        font-size: 13px;
        padding: 6px 0;
        border: none;
        background: transparent;
    }

    .file-row-btns {
        margin-top: 10px;
    }

    .file-row-btns button {
        padding: 7px 14px;
        font-size: 13px;
        border-radius: 6px;
        border: 1px solid #2563eb;
        background: #2563eb;
        color: #ffffff;
        cursor: pointer;
        transition: background 0.15s ease, border-color 0.15s ease,
                    transform 0.05s ease, box-shadow 0.15s ease;
    }

    .file-row-btns button:hover {
        background: #1d4ed8;
        border-color: #1d4ed8;
        box-shadow: 0 2px 6px rgba(37, 99, 235, 0.25);
        transform: translateY(-1px);
    }

    .file-row-btns button:active {
        transform: translateY(0);
        box-shadow: none;
    }

    /* 버튼 영역 있을 때를 대비해 기본 스타일 유지 */
    .btn-area {
        text-align: center;
        margin-top: 20px;
    }

    .btn-area button {
        padding: 8px 20px;
        margin: 0 5px;
        font-size: 14px;
        border-radius: 6px;
        border: 1px solid #d1d5db;
        background: #f9fafb;
        cursor: pointer;
        transition: background 0.15s ease, border-color 0.15s ease;
    }

    .btn-area button:hover {
        background: #e5e7eb;
        border-color: #9ca3af;
    }
</style>
<!-- jQuery -->
<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
<script>
	// 차단 확장자 배열
	var extList = [];
	 
	// 페이지 로드 시 리스트 조회
	$(document).ready(function () {
		<c:forEach var="item" items="${extList}">
	       extList.push("${item.extName}");
	   </c:forEach>
	});
	 
	// 확장자 관리 팝업 오픈
	function openExtPopup() {
	    var url = "/extension/extmanage_pop";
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
    
	// 팝업에서 수정 시, 차단 확장자 배열 다시 셋팅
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
	                }
	                
	                // 확장자 display 갱신
	                var html = "업로드 제한 확장자 : ";

                    if (extList.length > 0) {
                        for (var i = 0; i < extList.length; i++) {
                            html += extList[i] + " ";
                        }
                    } else {
                        html += "";
                    }

                    $("#extDisplay").html(html);
	            } else {
	                alert(res.message);
	            }
	        },
	        error: function () {
	            alert("조회 중 오류가 발생하였습니다.");
	        }
	    });
	}
 </script>
</head>
<body>
<div class="board-wrap">
    <h2>파일 확장자 차단</h2>
    <form id="boardForm" action="/board/save" method="post" enctype="multipart/form-data">
        <table>
        	<tr>
        		<td colspan="2" id="extDisplay">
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
