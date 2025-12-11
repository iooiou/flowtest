package fileblock.extension.domain;

public class ExtensionVO {
	private String extName;  // 확장자명 (bat, exe, jpg 등)
    private String extType;  // 확장자 타입 (F 등)
    private String useYn;    // 사용 여부 (Y/N)
    
    
	public String getExtName() {
		return extName;
	}
	public void setExtName(String extName) {
		this.extName = extName;
	}
	public String getExtType() {
		return extType;
	}
	public void setExtType(String extType) {
		this.extType = extType;
	}
	public String getUseYn() {
		return useYn;
	}
	public void setUseYn(String useYn) {
		this.useYn = useYn;
	}
}
