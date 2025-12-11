<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<html>
<head>
<meta charset="UTF-8">
<title>확장자 관리</title>

<style>
    .tag-list { display: flex; flex-wrap: wrap; gap: 6px; margin-top: 10px; }
    .tag {
        padding: 4px 8px;
        background: #eee;
        border-radius: 4px;
        display: inline-flex;
        align-items: center;
        font-size: 13px;
    }
    .tag .remove {
        cursor: pointer;
        margin-left: 5px;
        color: red;
        font-weight: bold;
    }
    .readonly-input {
	    background-color: #f0f0f0 !important;
	    cursor: not-allowed;
	}
</style>

<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>

<script>

//✅ 페이지 로드 시 리스트 조회
$(document).ready(function () {
    selectcstext();
});

// ✅ 고정 확장자 체크/해제 시마다 호출
$(function () {
    $(document).on("change", ".fixed-ext", function () {
        var extName = $(this).val();             // exe, bat, js ...
        var checked = $(this).is(":checked");   // true / false

        updateext(extName, checked);
    });
});

// ✅ 사용자 확장자 추가 버튼 클릭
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

$(document).on("keydown", "#customExtText", function (e) {
    if (e.key === "Enter") {
        e.preventDefault();
        $("#addExtBtn").click();
    }
});

// ✅ x 클릭 시 삭제
$(document).on("click", ".tag .remove", function () {
    var $tag = $(this).closest(".tag");
    var extName = $tag.data("ext");   // data-ext 값

    if (!confirm(extName + " 확장자를 삭제하시겠습니까?")) {
        return;
    }

    deleteext(extName);
});


// ✅ 확장자 목록 조회
function selectcstext() {
    $.ajax({
        url: "/extension/selectcstext",
        type: "POST",
        dataType: "json",
        success: function (res) {
            if (res.result === "SUCCESS") {

                // ✅ 1. 태그 목록 전체 비우기
                $(".tag-list").empty();

                // ✅ 2. 서버에서 받은 최신 리스트로 다시 생성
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

                // ✅ 3. 카운트 갱신
                $("#custom-count").text(res.customCnt);
                
             	// ⭐ 200 제한 처리
                if (res.customCnt >= 10) {
                    // 숫자 색상 빨간색
                    $("#custom-count").css("color", "red");
                    // 입력창 readonly
                    $("#customExtText").prop("readonly", true).addClass("readonly-input");
                    // 추가 버튼 비활성화
                    $("#addExtBtn").prop("disabled", true);

                } else {
                    // ⭐ 200 미만이면 원래대로 복구
                    $("#custom-count").css("color", "");
                    $("#customExtText").prop("readonly", false).removeClass("readonly-input");
                    $("#addExtBtn").prop("disabled", false);
                }
                
             	// ✅ 부모 화면 갱신
                if (window.opener && !window.opener.closed) {
                    window.opener.setExtList();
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


// ✅ 고정 확장자 업데이트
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
                alert(res.message || "저장 중 오류가 발생했습니다.");
            }
            else {
            	// ✅ 부모 화면 갱신
                if (window.opener && !window.opener.closed) {
                    window.opener.setExtList();
                }
            }
        },
        error: function () {
            alert("통신 오류가 발생했습니다.");
        }
    });
}


// ✅ 사용자 확장자 추가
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
                alert("추가 성공!");
                selectcstext(); // ✅ 목록 갱신
            } else {
                alert(res.message);
            }
            
            $("#customExtText").val("");
            $("#customExtText").focus();
        },
        error: function () {
            alert("서버 오류");
        }
    });
}


// ✅ 사용자 확장자 삭제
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
                selectcstext(); // ✅ 목록 재조회
            } else {
                alert("삭제에 실패했습니다.");
            }
        },
        error: function () {
            alert("서버 오류로 삭제에 실패했습니다.");
        }
    });
}

function sanitizeExtInput(input) {
    let v = input.value;

    // 1) 소문자로 변환
    v = v.toLowerCase();

    // 2) 영어·숫자가 아닌 문자 제거 (공백, 점 포함)
    v = v.replace(/[^a-z0-9]/g, '');

    input.value = v;
}

</script>
</head>

<body>

<h3>확장자 관리</h3>

<!-- 고정 확장자 체크박스 -->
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

<!-- 2. 커스텀 확장자 입력 -->
<div class="row">
    <div class="row-label">
        <span class="row-title">커스텀 확장자</span>
    </div>
    <div class="row-body">
        <div class="custom-input-wrap">
            <!-- 실제 입력 제한은 maxlength로만 표시 (요건: 20자리) -->
            <input type="text" id="customExtText" placeholder="확장자 입력" maxlength="20" oninput="sanitizeExtInput(this)">
            <button type="button" id="addExtBtn">추가</button>
        </div>
        <!-- 3. 커스텀 확장자 리스트 영역 -->
        <div class="custom-box-wrap">
		    <span id="custom-count">0</span>/200
		    <div class="tag-list">
		    </div>
		</div>
    </div>
</div>

</body>
</html>
