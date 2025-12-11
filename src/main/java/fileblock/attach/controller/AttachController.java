package fileblock.attach.controller;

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

@Controller
public class AttachController {
	
	private static final Logger logger = LoggerFactory.getLogger(AttachController.class);
	
	@Autowired
	ExtensionService extensionService;
	
	/**
	 * 파일 확장자 차단 확인 페이지
	 * @param request
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/")
	public String manage(HttpServletRequest request, Model model) throws Exception {
		ExtensionVO extensionVO = new ExtensionVO();
    	extensionVO.setUseYn("Y");
    	
        model.addAttribute("extList", extensionService.selectCustomExtList(extensionVO));
	    return "attach/attach_test";
	}
	
	/**
	 * 차단 확장자 목록 조회
	 * @param request
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/attach/selectextlist", method = RequestMethod.POST)
	@ResponseBody
	public Map<String, Object> selectExtensionList(HttpServletRequest request) throws Exception {

	    Map<String, Object> resultMap = new HashMap<String, Object>();

	    try {
	    	ExtensionVO extensionVO = new ExtensionVO();
	    	extensionVO.setUseYn("Y");
	    	
	        List<ExtensionVO> customList = extensionService.selectCustomExtList(extensionVO);

	        resultMap.put("result", "SUCCESS");
	        resultMap.put("extList", customList);

	    } catch (Exception e) {
	        e.printStackTrace();
	        resultMap.put("result", "FAIL");
	        resultMap.put("message", "목록 조회 중 오류가 발생했습니다.");
	    }

	    return resultMap;
	}
	
}
