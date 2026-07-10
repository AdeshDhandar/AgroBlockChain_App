package agro.miner1;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RestController;
 
import api.Base64Decoder;
import api.Cart;
import api.JavaFuns;
import api.Orders;
import api.Param;
import api.Transactions;

@RestController
public class AgroController {
	@RequestMapping(value = "/getTransactions", method = RequestMethod.POST )
	public ResponseEntity getTransactions(@RequestBody Param response) {
		//List<CacheGroups> response = new ArrayList<CacheGroups>();
		System.out.println("in api cache "+response.getUserid());
		System.out.println("in api cache "+response.getUserid());
		Transactions obj=new Transactions();
		try { 
			//obj.getDocs(response.getUserid()); 
			//Base64Decoder decoder=new Base64Decoder();
			// String param1=decoder.decodeBase64String(param);
			 obj.getTransactions(response.getIds()); 
		}
		catch (Exception e) {
			// TODO: handle exception
			System.out.println("err in usergroupapi="+e.getMessage());
			obj.setProdName(e.getMessage());
		}
		return ResponseEntity.ok(obj);
		 
	//	return Response.status(201).entity(result).build();
	}
	@RequestMapping(value = "/insertTransactions", method = RequestMethod.POST )
	public ResponseEntity insertTransactions(@RequestBody Transactions trans) {
		//List<CacheGroups> response = new ArrayList<CacheGroups>();
		System.out.println("in api cache "+trans.getUserid());
		System.out.println("in api cache "+trans.getUserid());
		//Transactions obj=new Transactions();
		try { 
			//obj.getDocs(response.getUserid()); 
			//Base64Decoder decoder=new Base64Decoder();
			// String param1=decoder.decodeBase64String(param);
			 trans.InsertTrans(); 
			 trans.setProdName("Inserted");
		}
		catch (Exception e) {
			// TODO: handle exception
			System.out.println("err in usergroupapi="+e.getMessage());
			trans.setProdName(e.getMessage());
		}
		return ResponseEntity.ok(trans);
		 
	//	return Response.status(201).entity(result).build();
	}
	@RequestMapping(value = "/removeFromCart", method = RequestMethod.POST )
	public ResponseEntity removeFromCart(@RequestBody Cart cart) {
		//List<CacheGroups> response = new ArrayList<CacheGroups>();
		System.out.println("in api cache "+cart.getUserid());
		System.out.println("in api cache "+cart.getUserid());
		//Transactions obj=new Transactions();
		try { 
			//obj.getDocs(response.getUserid()); 
			//Base64Decoder decoder=new Base64Decoder();
			// String param1=decoder.decodeBase64String(param);
			 cart.removeItems(); 
			 cart.setTitle("removed");
		}
		catch (Exception e) {
			// TODO: handle exception
			System.out.println("err in usergroupapi="+e.getMessage());
			cart.setTitle(e.getMessage());
		}
		return ResponseEntity.ok(cart);
		 
	//	return Response.status(201).entity(result).build();
	}
	@RequestMapping(value = "/addToCart", method = RequestMethod.POST )
	public ResponseEntity addToCart(@RequestBody Cart cart) {
		//List<CacheGroups> response = new ArrayList<CacheGroups>();
		System.out.println("in api cache "+cart.getUserid());
		System.out.println("in api cache "+cart.getUserid());
		//Transactions obj=new Transactions();
		try { 
			//obj.getDocs(response.getUserid()); 
			//Base64Decoder decoder=new Base64Decoder();
			// String param1=decoder.decodeBase64String(param);
			 cart.addToCart(); 
			 cart.setTitle("Inserted");
		}
		catch (Exception e) {
			// TODO: handle exception
			System.out.println("err in usergroupapi="+e.getMessage());
			cart.setTitle(e.getMessage());
		}
		return ResponseEntity.ok(cart);
		 
	//	return Response.status(201).entity(result).build();
	}
	@RequestMapping(value = "/addToCart1", method = RequestMethod.POST )
	public ResponseEntity addToCart1(@RequestBody Cart cart) {
		//List<CacheGroups> response = new ArrayList<CacheGroups>();
		System.out.println("in api cache "+cart.getUserid());
		System.out.println("in api cache "+cart.getUserid());
		//Transactions obj=new Transactions();
		try { 
			//obj.getDocs(response.getUserid()); 
			//Base64Decoder decoder=new Base64Decoder();
			// String param1=decoder.decodeBase64String(param);
			 cart.addToCart1(); 
			 cart.setTitle("Inserted");
		}
		catch (Exception e) {
			// TODO: handle exception
			System.out.println("err in usergroupapi="+e.getMessage());
			cart.setTitle(e.getMessage());
		}
		return ResponseEntity.ok(cart);
		 
	//	return Response.status(201).entity(result).build();
	}
	@RequestMapping(value = "/insertOrders", method = RequestMethod.POST )
	public ResponseEntity insertOrders(@RequestBody Orders order) {
		//List<CacheGroups> response = new ArrayList<CacheGroups>();
		System.out.println("in api cache "+order.getUserid());
		System.out.println("in api cache "+order.getUserid());
		//Transactions obj=new Transactions();
		try { 
			//obj.getDocs(response.getUserid()); 
			//Base64Decoder decoder=new Base64Decoder();
			// String param1=decoder.decodeBase64String(param);
			order.placeOrder(); 
			order.setTitle("Inserted");
		}
		catch (Exception e) {
			// TODO: handle exception
			System.out.println("err in usergroupapi="+e.getMessage());
			order.setTitle(e.getMessage());
		}
		return ResponseEntity.ok(order);
		 
	//	return Response.status(201).entity(result).build();
	}
	@RequestMapping(value = "/process", method = RequestMethod.POST )
	public ResponseEntity process(@RequestBody Orders order) {
		//List<CacheGroups> response = new ArrayList<CacheGroups>();
		System.out.println("in api cache "+order.getUserid());
		System.out.println("in api cache "+order.getUserid());
		//Transactions obj=new Transactions();
		try { 
			//obj.getDocs(response.getUserid()); 
			//Base64Decoder decoder=new Base64Decoder();
			// String param1=decoder.decodeBase64String(param);
			JavaFuns jf=new JavaFuns();
			if(jf.execute(order.getTitle()))
			order.setTitle("Inserted");
		}
		catch (Exception e) {
			// TODO: handle exception
			System.out.println("err in usergroupapi="+e.getMessage());
			order.setTitle(e.getMessage());
		}
		return ResponseEntity.ok(order);
		 
	//	return Response.status(201).entity(result).build();
	}
}
