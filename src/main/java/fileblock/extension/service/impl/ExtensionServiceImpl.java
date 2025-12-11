package fileblock.extension.service.impl;

import java.util.List;

import javax.annotation.Resource;

import org.springframework.stereotype.Service;

import fileblock.extension.dao.ExtensionDAO;
import fileblock.extension.domain.ExtensionVO;
import fileblock.extension.service.ExtensionService;

@Service("extensionService")
public class ExtensionServiceImpl implements ExtensionService {

    @Resource
    private ExtensionDAO extensionDAO;

    
    /**
	 * 확장자 목록 조회
	 * @param extensionVO
	 * @return
	 * @throws Exception
	 */
    @Override
    public List<ExtensionVO> selectCustomExtList(ExtensionVO extensionVO) throws Exception {
        return extensionDAO.selectExtensionList(extensionVO);
    }
    
    /**
	 * 고정 확장자 사용여부 수정
	 * @param extensionVO
	 * @return
	 * @throws Exception
	 */
    @Override
    public int updateExtensionUseYn(ExtensionVO extensionVO) throws Exception {
        return extensionDAO.updateExtensionUseYn(extensionVO);
    }
    
    /**
	 * 커스텀 확장자 등록
	 * @param extensionVO
	 * @return
	 * @throws Exception
	 */
    @Override
    public int insertCustomExt(ExtensionVO extensionVO) throws Exception {
    	ExtensionVO dupCheckVO = new ExtensionVO();
    	dupCheckVO.setExtName(extensionVO.getExtName());
    	
    	List<ExtensionVO> dupList = extensionDAO.selectExtensionList(dupCheckVO);
    	
    	if(dupList.size() > 0) {
    		boolean hasFixedDup  = false;
    	    boolean hasCustomDup = false;
    	    
    	    for (ExtensionVO vo : dupList) {
    	        String type = vo.getExtType();
    	        
    	        // 고정 확장자가 존재할 경우,
    	        if ("F".equals(type)) hasFixedDup = true; 
    	        // 커스텀 확장자가 존재할 경우,
    	        else if ("C".equals(type)) hasCustomDup = true;
    	    }
    	    
    	    // 커스텀 확장자가 존재할 경우,
    	    if (hasCustomDup) return -1;
    	    // 고정 확장자가 존재할 경우,
    	    if (hasFixedDup) return -2;
    	}
    	int dupCheck = extensionDAO.selectExtensionCount(dupCheckVO);
    	if (dupCheck > 0) return -1;
    	
    	// 커스텀 확장자가 200개 이상인 경우,
    	ExtensionVO cntCheckVO = new ExtensionVO();
    	cntCheckVO.setExtType("C");
    	int totalCount = extensionDAO.selectExtensionCount(cntCheckVO);
    	if (totalCount >= 200) return -3;

    	return extensionDAO.insertCustomExtension(extensionVO);
    }
    
    /**
	 * 커스텀 확장자 삭제
	 * @param extensionVO
	 * @return
	 * @throws Exception
	 */
    @Override
    public int deleteCustomExtension(ExtensionVO extensionVO) throws Exception {
        return extensionDAO.deleteCustomExtension(extensionVO);
    }

}