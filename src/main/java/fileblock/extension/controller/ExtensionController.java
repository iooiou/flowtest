package fileblock.extension.controller;


import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpServletRequest;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import fileblock.extension.domain.ExtensionVO;
import fileblock.extension.service.ExtensionService;

/**
 * Handles requests for the application home page.
 */
@Controller
public class ExtensionController {
	
	private static final Logger logger = LoggerFactory.getLogger(ExtensionController.class);
	
	@Autowired
	ExtensionService extensionService;
	
	@RequestMapping(value = "/extension/extmanage_pop")
	public String manage(HttpServletRequest request, Model model) throws Exception {
		
		ExtensionVO fixedVO = new ExtensionVO();
		fixedVO.setExtType("F");
    	
        model.addAttribute("fixedList", extensionService.selectCustomExtList(fixedVO));
	    return "extension/extmanage_pop";
	}
	
	@RequestMapping(value = "/extension/selectcstext", method = RequestMethod.POST)
	@ResponseBody
	public Map<String, Object> selectCustomExt(HttpServletRequest request) throws Exception {

	    Map<String, Object> resultMap = new HashMap<String, Object>();

	    try {
	    	ExtensionVO extensionVO = new ExtensionVO();
	    	extensionVO.setExtType("C");
	    	
	        List<ExtensionVO> customList = extensionService.selectCustomExtList(extensionVO);

	        resultMap.put("result", "SUCCESS");
	        resultMap.put("customList", customList);
	        resultMap.put("customCnt", customList.size());

	    } catch (Exception e) {
	        e.printStackTrace();
	        resultMap.put("result", "FAIL");
	        resultMap.put("message", "목록 조회 중 오류가 발생했습니다.");
	    }

	    return resultMap;
	}
	
	@RequestMapping(value = "/extension/updateext", method = RequestMethod.POST)
	@ResponseBody
	public Map<String, Object> updateExtension(HttpServletRequest request) {

	    Map<String, Object> resultMap = new HashMap<String, Object>();

	    try {
	    	
	    	String extName = request.getParameter("extName");
	    	String checked = request.getParameter("checked");
	    	
	        // 소문자 통일
	        extName = extName.toLowerCase().trim();

	        // 체크 여부 판단
	        String useYn = "true".equals(checked) ? "Y" : "N";
	        
	        ExtensionVO updtVO = new ExtensionVO();
	        updtVO.setExtName(extName);
	        updtVO.setUseYn(useYn);
	        
	        int updateCnt = extensionService.updateExtensionUseYn(updtVO);

	        if (updateCnt > 0) {
	            resultMap.put("result", "SUCCESS");
	        } else {
	            resultMap.put("result", "FAIL");
	            resultMap.put("message", "업데이트 대상이 없습니다.");
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	        resultMap.put("result", "FAIL");
	        resultMap.put("message", "저장 중 오류가 발생했습니다.");
	    }

	    return resultMap;
	}
	
	@RequestMapping(value = "/extension/insertext", method = RequestMethod.POST)
    @ResponseBody
    public Map<String, Object> insertExtension(HttpServletRequest request) {

        Map<String, Object> resultMap = new HashMap<String, Object>();

        try {
        	String extName = request.getParameter("extName");
        	
            ExtensionVO isrtVO = new ExtensionVO();
            isrtVO.setExtName(extName);
            isrtVO.setExtType("C");   // 커스텀이면 C 로 사용
            isrtVO.setUseYn("Y");     // 기본값 사용 Y

            int result = extensionService.insertCustomExt(isrtVO);
            
            if (result == -1) {
                resultMap.put("result", "DUPLICATECUSTOM");
                resultMap.put("message", "이미 존재하는 확장자입니다.");
            } else if (result == -2) {
                resultMap.put("result", "DUPLICATEFIXED");
                resultMap.put("message", "고정 확장자와 중복되는 값은 등록할 수 없습니다.");
            } else if (result == -3) {
                resultMap.put("result", "LIMIT");
                resultMap.put("message", "최대 200개까지 등록 가능합니다.");
            } else {
            	resultMap.put("result", "SUCCESS");
            }

        } catch (Exception e) {
            e.printStackTrace();
            resultMap.put("result", "FAIL");
            resultMap.put("message", "저장 중 오류가 발생했습니다.");
        }

        return resultMap;
    }
	
	@RequestMapping(value = "/extension/deleteext", method = RequestMethod.POST)
	@ResponseBody
	public Map<String, Object> deleteExtension(HttpServletRequest request) {

	    Map<String, Object> resultMap = new HashMap<String, Object>();

	    try {
	    	String extName = request.getParameter("extName");
	    	
	        ExtensionVO deltVO = new ExtensionVO();
	        deltVO.setExtName(extName);

	        int result = extensionService.deleteCustomExtension(deltVO);

	        if (result > 0) {
	            resultMap.put("result", "SUCCESS");
	        } else {
	            resultMap.put("result", "FAIL");
	            resultMap.put("message", "삭제 대상이 존재하지 않습니다.");
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	        resultMap.put("result", "FAIL");
	        resultMap.put("message", "삭제 중 오류가 발생했습니다.");
	    }

	    return resultMap;
	}

}

