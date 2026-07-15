package com.mbc.project.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.mbc.project.dao.BbsDao;
import com.mbc.project.dao.MemberDao;
import com.mbc.project.dto.BbsDto;

@WebServlet("/bbs")
public class BbsController extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		doProc(req, resp);
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		doProc(req, resp);
	}

	protected void doProc(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		System.out.println("BbsController doProc");
		BbsDao dao = BbsDao.getInstance();
		
		request.setCharacterEncoding("UTF-8");
		String param = request.getParameter("param");
		
		
		if (param.equals("bbslist")) {
		    System.out.println("BbsController doProc"); 
		    
		    String category = request.getParameter("category");
		    String keyword = request.getParameter("keyword");
		   // 카테고리 & 검색어
		    if(category == null) {
		    	category = "title";
		    	
		    }if(keyword == null) {
		    	keyword = "";
		    }
		    
		    // page number
		    String sPageNumber = request.getParameter("pageNumber");
		    int pageNumber = 0;
		    
		    // parameter로 넘어 온 값이 있을 때
		    if(sPageNumber != null && !sPageNumber.equals("")) {
		    	pageNumber = Integer.parseInt(sPageNumber);
		    }
		    // 글 목록
		    List<BbsDto> list = dao.getBbsList(category, keyword, pageNumber);
		    
		    // 글의 총 수
		    int count = dao.getAllBbs(category, keyword);
		    
		    // 페이지 계산
		    int pageBbs = count / 10;
		    if((count % 10) > 0) {
		    	pageBbs += 1;
		    }


		
		// 짐싸
		request.setAttribute("list", list);  // 글 목록
		request.setAttribute("pageBbs", pageBbs); // 페이지의 총 수
		request.setAttribute("pageNumber", pageNumber); // 현재 페이지
		request.setAttribute("category", category); 
		request.setAttribute("keyword", keyword);
		
		forward("bbslist.jsp", request, response);
	
	
	}else if (param.equals("bbswrite")) {
		String id = request.getParameter("id");
		String title = request.getParameter("title");
		String content = request.getParameter("content");
		
		dao.bbswrite(new BbsDto(id, title, content));
		response.sendRedirect("./bbs?param=bbslist");
		
	} else if (param.equals("bbsdetail")) {
		// String sSeq = request.getParameter("seq");
		int seq = Integer.parseInt(request.getParameter("seq")); 
		
		// 조회수 증가
		dao.getReadcount(seq);
		
		// dto
		BbsDto dto = dao.getBbs(seq);
		
		// 짐싸!
		request.setAttribute("dto", dto);
		
		// 잘가~~
		forward("bbsdetail.jsp", request, response);
	} else if(param.equals("bbsanswer")) {
		int seq = Integer.parseInt(request.getParameter("seq"));
		String id = request.getParameter("id");
		String title = request.getParameter("title");
		String content = request.getParameter("content");
		
		if(id != null && !id.equals("")) {
			dao.answerUpdate(seq);
			boolean isS = dao.answerInsert(seq, new BbsDto(id, title, content));
			if(isS) {
				response.sendRedirect("./bbs?param=bbslist");
			}
		} else {
			BbsDto dto = dao.getBbs(seq); 
			request.setAttribute("dto", dto);
			request.getRequestDispatcher("bbsanswer.jsp").forward(request, response);
			return;
		}
	} else if(param.equals("bbsupdate")) {
	    int seq = Integer.parseInt(request.getParameter("seq"));
		String title = request.getParameter("title");
		String content = request.getParameter("content");
		String mode = request.getParameter("mode");
		
		if(mode != null && mode.equals("del")) {
			dao.bbsdel(seq);
			response.sendRedirect("./bbs?param=bbslist");
			return;
		}
		
		if(title != null && !title.equals("")) {
			boolean isS = dao.bbsupdate(seq, title, content);
			if(isS) {
				response.sendRedirect("./bbs?param=bbslist");
			}
		} else {
			BbsDto dto = dao.getBbs(seq);
			request.setAttribute("dto", dto);
			request.getRequestDispatcher("bbsupdate.jsp").forward(request, response);
			return;
		}
		}

	}
public void forward(String url, HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	RequestDispatcher rd = request.getRequestDispatcher(url);
	rd.forward(request, response);
}
}

