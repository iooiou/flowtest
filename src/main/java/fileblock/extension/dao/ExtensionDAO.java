package fileblock.extension.dao;

import java.util.List;

import javax.annotation.Resource;

import org.mybatis.spring.SqlSessionTemplate;
import org.springframework.stereotype.Repository;

import fileblock.extension.domain.ExtensionVO;

@Repository
public class ExtensionDAO {
	
	private static final String NS = "fileblock.extension.mapper.ExtensionMapper.";

    @Resource
    private SqlSessionTemplate sqlSession;
    
    
    /**
     * 확장자 목록 조회
     * @param extensionVO
     * @return
     */
	public List<ExtensionVO> selectExtensionList(ExtensionVO extensionVO) {
	    return sqlSession.selectList(NS + "selectExtensionList", extensionVO);
	}
	
	/**
	 * 확장자 개수 조회
	 * @param extensionVO
	 * @return
	 */
	public int selectExtensionCount(ExtensionVO extensionVO) {
	    return sqlSession.selectOne(NS + "selectExtensionCount", extensionVO);
	}
	
	/**
	 * 고정 확장자 사용여부 수정
	 * @param extensionVO
	 * @return
	 */
	public int updateExtensionUseYn(ExtensionVO extensionVO) {
	    return sqlSession.update(NS + "updateExtensionUseYn", extensionVO);
	}
	
	/**
	 * 커스텀 확장자 등록
	 * @param extensionVO
	 * @return
	 */
	public int insertCustomExtension(ExtensionVO extensionVO) {
	    return sqlSession.insert(NS + "insertCustomExtension", extensionVO);
	}
	
	/**
	 * 커스텀 확장자 삭제
	 * @param extensionVO
	 * @return
	 */
	public int deleteCustomExtension(ExtensionVO extensionVO) {
	    return sqlSession.delete(NS + "deleteCustomExtension", extensionVO);
	}
}
