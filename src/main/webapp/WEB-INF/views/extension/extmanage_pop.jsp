<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
<meta charset="UTF-8">
<title>확장자 관리</title>
<style>
    * {
        box-sizing: border-box;
    }

    body {
        margin: 0;
        padding: 16px 18px 20px;
        font-family: "Segoe UI", Arial, sans-serif;
        background: #f3f4f6;
        color: #111827;
    }

    /* 전체 카드 느낌 */
    body > div,
    .popup-wrap {
        background: #ffffff;
        border-radius: 10px;
        padding: 18px 20px 20px;
        box-shadow: 0 6px 16px rgba(0, 0, 0, 0.06);
    }

    h3 {
        margin: 0 0 14px;
        font-size: 18px;
        font-weight: 600;
        color: #111827;
    }

    /* 고정 확장자 체크박스 영역 */
    body > div > label,
    .fixed-ext-wrap label {
        display: inline-flex;
        align-items: center;
        margin: 4px 10px 4px 0;
        font-size: 13px;
        color: #374151;
        cursor: pointer;
    }

    body > div > label input[type="checkbox"],
    .fixed-ext-wrap input[type="checkbox"] {
        margin-right: 4px;
        cursor: pointer;
    }

    hr {
        border: none;
        border-top: 1px solid #e5e7eb;
        margin: 14px 0 16px;
    }

    /* 행 구조 */
    .row {
        display: flex;
        align-items: flex-start;
        gap: 10px;
        font-size: 14px;
    }

    .row-label {
        width: 110px;
        padding-top: 5px;
    }

    .row-title {
        font-weight: 600;
        color: #4b5563;
    }

    .row-body {
        flex: 1;
    }

    /* 입력 + 버튼 */
    .custom-input-wrap {
        display: flex;
        align-items: center;
        gap: 8px;
        margin-bottom: 8px;
    }

    #customExtText {
        flex: 1;
        padding: 7px 10px;
        border: 1px solid #d1d5db;
        border-radius: 6px;
        font-size: 13px;
        outline: none;
        transition: border-color 0.15s ease, box-shadow 0.15s ease;
    }

    #customExtText:focus {
        border-color: #2563eb;
        box-shadow: 0 0 0 1px rgba(37, 99, 235, 0.25);
    }

    #addExtBtn {
        padding: 7px 14px;
        font-size: 13px;
        border-radius: 6px;
        border: 1px solid #2563eb;
        background: #2563eb;
        color: #ffffff;
        cursor: pointer;
        white-space: nowrap;
        transition: background 0.15s ease, border-color 0.15s ease,
                    transform 0.05s ease, box-shadow 0.15s ease;
    }

    #addExtBtn:hover {
        background: #1d4ed8;
        border-color: #1d4ed8;
        box-shadow: 0 2px 6px rgba(37, 99, 235, 0.25);
        transform: translateY(-1px);
    }

    #addExtBtn:active {
        transform: translateY(0);
        box-shadow: none;
    }

    /* 커스텀 박스 영역 (카운트 + 태그 리스트) */
    .custom-box-wrap {
        margin-top: 4px;
        padding: 8px 10px 10px;
        border-radius: 8px;
        border: 1px solid #e5e7eb;
        background: #f9fafb;
        font-size: 12px;
        color: #6b7280;
    }

    #custom-count {
        font-weight: 600;
        color: #111827;
    }

    .tag-list {
        display: flex;
        flex-wrap: wrap;
        gap: 6px;
        margin-top: 8px;
    }

    .tag {
        padding: 4px 9px;
        background: #e0ecff;
        border-radius: 999px;
        display: inline-flex;
        align-items: center;
        font-size: 12px;
        color: #1d4ed8;
    }

    .tag .remove {
        cursor: pointer;
        margin-left: 6px;
        font-weight: 700;
        font-size: 11px;
        color: #9ca3af;
        transition: color 0.15s ease, transform 0.05s ease;
    }

    .tag .remove:hover {
        color: #ef4444;
        transform: translateY(-0.5px);
    }

    .readonly-input {
        background-color: #f3f4f6 !important;
        cursor: not-allowed;
    }
</style>
<!-- jQuery -->
<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
<script>

// 페이지 로드 시 리스트 조회 및 커스텀 확장자 영역 셋팅
$(document).ready(function () {
    selectcstext();
});

// 고정 확장자 체크박스 체크/해제 시 수정
$(function () {
    $(document).on("change", ".fixed-ext", function () {
        var extName = $(this).val();
        var checked = $(this).is(":checked");

        updateext(extName, checked);
    });
});

// 커스텀 확장자 추가 버튼 클릭 시 추가
$(document).on("click", "#addExtBtn", function () {
	var count = parseInt($("#custom-count").text(), 10);

    if (count >= 200) {
        alert("확장자는 200개까지만 등록할 수 있습니다.");
        return;
    }
    
    var customExt = $("#customExtText").val().trim();

    if (customExt === "") {
        alert("확장자를 입력하세요.");
        return;
    }

    insertext(customExt);
});

// 커스텀 확장자 입력 필드 엔터 시 추가
$(document).on("keydown", "#customExtText", function (e) {
    if (e.key === "Enter") {
        e.preventDefault();
        $("#addExtBtn").click();
    }
});

// x 클릭 시 삭제
$(document).on("click", ".tag .remove", function () {
    var $tag = $(this).closest(".tag");
    var extName = $tag.data("ext");   // data-ext 값

    if (!confirm(extName + " 확장자를 삭제하시겠습니까?")) {
        return;
    }

    deleteext(extName);
});


// 확장자 리스트 조회 및 커스텀 확장자 영역 셋팅, 부모 화면 셋팅 ajax 호출
function selectcstext() {
    $.ajax({
        url: "/extension/selectcstext",
        type: "POST",
        dataType: "json",
        success: function (res) {
            if (res.result === "SUCCESS") {

                $(".tag-list").empty();

                if (res.customList && res.customList.length > 0) {
                    for (var i = 0; i < res.customList.length; i++) {
                        var ext = res.customList[i].extName;

                        $(".tag-list").append(
                            '<div class="tag" data-ext="' + ext + '">' +
                                ext +
                                '<span class="remove">x</span>' +
                            '</div>'
                        );
                    }
                }

                $("#custom-count").text(res.customCnt);
                
             	// 200개 초과 시 css, prop 컨트롤
                if (res.customCnt >= 200) {
                    $("#custom-count").css("color", "red");
                    $("#customExtText").prop("readonly", true).addClass("readonly-input");
                    $("#addExtBtn").prop("disabled", true);

                } else {
                    $("#custom-count").css("color", "");
                    $("#customExtText").prop("readonly", false).removeClass("readonly-input");
                    $("#addExtBtn").prop("disabled", false);
                }
                
             	// 부모 화면 갱신 함수 호출
                if (window.opener && !window.opener.closed) {
                    window.opener.setExtList();
                }

            } else {
                alert(res.message);
            }
        },
        error: function () {
            alert("조회 중 오류가 발생하였습니다.");
        }
    });
}

// 고정 확장자 사용여부 업데이트
function updateext(extName, checked) {
    $.ajax({
        url: "/extension/updateext",
        type: "POST",
        dataType: "json",
        data: {
            extName: extName,
            checked: checked
        },
        success: function (res) {
            if (res.result !== "SUCCESS") {
            	alert(res.message);
            }
            else {
            	// 부모 화면 갱신 함수 호출
                if (window.opener && !window.opener.closed) {
                    window.opener.setExtList();
                }
            }
        },
        error: function () {
        	alert("저장 중 오류가 발생하였습니다.");
        }
    });
}

// 커스텀 확장자 추가
function insertext(customExt) {
    $.ajax({
        url: "/extension/insertext",
        type: "POST",
        dataType: "json",
        data: {
            extName: customExt
        },
        success: function (res) {
            if (res.result === "SUCCESS") {
                alert("확장자가 추가되었습니다.");
                selectcstext();	// 리스트 재조회 및 커스텀 확장자 영역 셋팅
            } else {
                alert(res.message);
            }
            
            $("#customExtText").val("");
            $("#customExtText").focus();
        },
        error: function () {
        	alert("저장 중 오류가 발생하였습니다.");
        }
    });
}

// 커스텀 확장자 삭제
function deleteext(extName) {
    $.ajax({
        url: "/extension/deleteext",
        type: "POST",
        dataType: "json",
        data: {
            extName: extName
        },
        success: function (res) {
            if (res.result === "SUCCESS") {
            	alert(extName + " 삭제되었습니다.");
                selectcstext();	// 리스트 재조회 및 커스텀 확장자 영역 셋팅
            } else {
            	alert(res.message);
            }
        },
        error: function () {
        	alert("삭제 중 오류가 발생하였습니다.");
        }
    });
}

// 커스텀 확장자 입력 유효성 컨트롤
function sanitizeExtInput(input) {
    let v = input.value;
    v = v.toLowerCase();
    v = v.replace(/[^a-z0-9]/g, '');

    input.value = v;
}
</script>
</head>

<body>
<h3>확장자 관리</h3>
<!-- 고정 확장자 -->
<div>
    <c:forEach var="ext" items="${fixedList}">
    <label>
        <input type="checkbox" class="fixed-ext"
               value="${ext.extName}"
               <c:if test="${ext.useYn == 'Y'}">checked</c:if>
        >
        ${ext.extName}
    </label>
</c:forEach>
</div>
<hr>
<!-- 커스텀 확장자 -->
<div class="row">
    <div class="row-label">
        <span class="row-title">커스텀 확장자</span>
    </div>
    <div class="row-body">
        <div class="custom-input-wrap">
            <input type="text" id="customExtText" placeholder="확장자 입력" maxlength="20" oninput="sanitizeExtInput(this)">
            <button type="button" id="addExtBtn">추가</button>
        </div>
        <div class="custom-box-wrap">
		    <span id="custom-count">0</span>/200
		    <div class="tag-list">
		    </div>
		</div>
    </div>
</div>
</body>
</html>
