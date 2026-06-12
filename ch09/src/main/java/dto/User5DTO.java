package dto;

/*
	DTO(Data Transfer Object)
	 - MVC 컴포넌트(Controller-service-dao)간 데이터 교환을 위한 객체
	 - 데이터베이스 테이블 튜플 객체(Entity, 테이블의 컬럼을 속성으로 갖는 객체)
*/
public class User5DTO {
	
	private int seq;
	private String name;
	private String gender;
	private int age;
	private String addr;
	
	// --- seq ---
	public int getSeq() {
		return seq;
	}

	public void setSeq(int seq) {
		this.seq = seq;
	}
	
	// 파라미터 자동 변환용 오버로딩
	public void setSeq(String seq) {
		if(seq != null && !seq.isEmpty()) {
			this.seq = Integer.parseInt(seq);
		}		
	}

	// --- name ---
	public String getName() {
		return name;
	}
	
	public void setName(String name) {
		this.name = name;
	}
	
	// --- gender ---
	public String getGender() {
		return gender;
	}
	
	public void setGender(String gender) {
		this.gender = gender;
	}
	
	// --- age ---
	public int getAge() {
		return age;
	}
	
	public void setAge(int age) {
		this.age = age;
	}
	
	// 파라미터 자동 변환용 오버로딩
	public void setAge(String age) {
		if(age != null && !age.isEmpty()) {
			this.age = Integer.parseInt(age);
		}		
	}
	
	// --- addr ---
	public String getAddr() {
		return addr;
	}
	
	public void setAddr(String addr) {
		this.addr = addr;
	}
	
	@Override
	public String toString() {
		return "User5DTO [seq=" + seq + ", name=" + name + ", gender=" + gender + ", age=" + age + ", addr=" + addr + "]";
	}
	
}