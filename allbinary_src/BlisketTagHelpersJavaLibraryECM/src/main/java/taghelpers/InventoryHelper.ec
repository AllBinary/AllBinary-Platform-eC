/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package taghelpers
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TagHelper"
import "LogUtil"
import "BasicItemData"
import "WeblisketSession"
import "HttpServletResponse"
import "HttpServletRequest"
import "StreetAddress"
import "SearchRequest"
import "StoreFrontData"
import "TransformInfoData"
import "StoreFrontFactory"
import "StoreFrontInterface"
import "AcceptableResponseGenerator"
import "SearchParams"
import "HashMap"
import "PageContext"
import "InventoryViewFactory"
import "InventoryViewSearchInterface"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringUtil"

public class InventoryHelper : TagHelper
{
public:
   LogUtil logUtil;
   BasicItemData basicItemData;
   WeblisketSession weblisketSession;
   HttpServletResponse response;
   HttpServletRequest request;
   StreetAddress streetAddress;
   JString id;
   SearchRequest searchRequest;

   void jfields_InventoryHelper()
   {
    this.logUtil = LogUtil_getInstance();
    this.basicItemData = BasicItemData_getInstance();
   }
   InventoryHelper jinit_InventoryHelper_2(HashMap propertiesHashMap, PageContext pageContext)
   {
      StoreFrontData jtemp1;
      TransformInfoData jtemp2;
      AcceptableResponseGenerator jtemp3;
      jinit_TagHelper_0();
      jfields_InventoryHelper();
      {
        JString storeName;
        JString xslFile;
        this.response = ((HttpServletResponse)(pageContext.getResponse()));
        this.request = ((HttpServletRequest)(pageContext.getRequest()));
        jtemp1 = StoreFrontData_getInstance();
        storeName = ((JString)(propertiesHashMap.get_(jtemp1.NAME)));
        jtemp2 = TransformInfoData_getInstance();
        xslFile = ((JString)(propertiesHashMap.get_(jtemp2.TEMPLATEFILENAME)));
        if (storeName != null) {
            JObject storeFrontInterface;
            JString contentType;
            SearchParams searchParams;
            storeFrontInterface = StoreFrontFactory_getInstance1(storeName);
            jtemp3 = AcceptableResponseGenerator_getInstance();
            contentType = jtemp3.get_(this.request);
            searchParams = (SearchParams { }).jinit_SearchParams_1(this.request);
            this.searchRequest = (SearchRequest { }).jinit_SearchRequest_6(storeFrontInterface, searchParams, xslFile, contentType, propertiesHashMap, pageContext);
        }
        this.getFormData();
      }
      return this;
   }
   void getFormData()
   {
        this.id = this.request.getParameter(this.basicItemData.ID);
   }
   virtual JString viewSummary()
   {
      LogConfigTypeFactory jtemp4;
      LogConfigTypeFactory jtemp5;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JObject inventoryViewSearchInterface;
            JString result;
            inventoryViewSearchInterface = InventoryViewFactory_getInstance1(this.searchRequest);
            result = ((JString)((void * (*)(void *, void *))JR_method(inventoryViewSearchInterface, "getProduct"))(inventoryViewSearchInterface, this.id));
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.SQLTAGS)) {
                this.logUtil.putF(JR_lit("Successfull Inventory View Summary"), this, JR_lit("viewSummary()"));
            }
            { JString jreturnValue = result; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JString error;
            error = JR_lit("Failed to View Summary");
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("viewSummary()"), e);
            }
            return JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(error), JR_ofString(JR_lit("<br>")))), JR_ofString(JR_lit("Exception: ")))), JR_ofObject(e))), JR_ofString(JR_lit("<br>")));
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JString search()
   {
      HashMap jtemp6;
      SearchParams jtemp7;
      LogConfigTypeFactory jtemp8;
      LogConfigTypeFactory jtemp9;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            StringUtil stringUtil;
            JString keywords;
            JObject inventoryViewSearchInterface;
            JString result;
            stringUtil = StringUtil_getInstance();
            jtemp7 = this.searchRequest.getParams();
            jtemp6 = jtemp7.get_();
            keywords = ((JString)(jtemp6.get_(this.basicItemData.KEYWORDS)));
            if (keywords == null || keywords.compareTo(stringUtil.EMPTY_STRING) == 0) {
                { JString jreturnValue = JR_lit("Please enter a keyword in the search field above the Search button."); JR_pop(&jtry2); return jreturnValue; }
            }
            inventoryViewSearchInterface = InventoryViewFactory_getInstance1(this.searchRequest);
            result = ((JString)((void * (*)(void *))JR_method(inventoryViewSearchInterface, "searchSingleDynamicPage"))(inventoryViewSearchInterface));
            jtemp8 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.SQLTAGS)) {
                this.logUtil.putF(JR_lit("Successful Inventory Dynamic Search"), this, JR_lit("searchSingleDynamicPage()"));
            }
            { JString jreturnValue = result; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            JString error;
            error = JR_lit("Failed to search Inventory by keyword");
            jtemp9 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("searchSingleDynamicPage()"), e);
            }
            return JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(error), JR_ofString(JR_lit("<br>")))), JR_ofString(JR_lit("Exception: ")))), JR_ofObject(e))), JR_ofString(JR_lit("<br>")));
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
};


void InventoryHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


