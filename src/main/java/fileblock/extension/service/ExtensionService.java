package fileblock.extension.service;

import java.util.List;

import fileblock.extension.domain.ExtensionVO;

public interface ExtensionService {
	
	/**
	 * 확장자 목록 조회
	 * @param extensionVO
	 * @return
	 * @throws Exception
	 */
	List<ExtensionVO> selectCustomExtList(ExtensionVO extensionVO) throws Exception;
	
	/**
	 * 고정 확장자 사용여부 업데이트
	 * @param extensionVO
	 * @return
	 * @throws Exception
	 */
	int updateExtensionUseYn(ExtensionVO extensionVO) throws Exception;
	
	/**
	 * 커스텀 확장자 등록
	 * @param extensionVO
	 * @return
	 * @throws Exception
	 */
	int insertCustomExt(ExtensionVO extensionVO) throws Exception;
	
	/**
	 * 커스텀 확장자 삭제
	 * @param extensionVO
	 * @return
	 * @throws Exception
	 */
	int deleteCustomExtension(ExtensionVO extensionVO) throws Exception;
}
