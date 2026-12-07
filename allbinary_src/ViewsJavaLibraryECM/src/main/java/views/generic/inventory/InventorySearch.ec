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
// package views.generic.inventory
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "InventoryViewSearchInterface"
import "LogUtil"
import "CommonStrings"
import "BasicItemData"
import "SearchRequest"
import "StoreFrontInterface"
import "SearchParams"
import "HashMap"
import "StaticPagesEntity"
import "Replace"
import "CommonSeps"
import "StringValidationUtil"
import "StringMaker"
import "AbPathData"
import "InputOutputTypeData"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "ServiceClientInformationInterfaceFactory"
import "AbeClientInformationInterface"
import "InventorySearchUtil"
import "BasicArrayList"
import "InventorySearchProductUtil"

public class InventorySearch : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   BasicItemData basicItemData;
   SearchRequest searchRequest;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "InventoryViewSearchInterface") || JObject::jimplements(jname);
   }

   void jfields_InventorySearch()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.basicItemData = BasicItemData_getInstance();
   }
   InventorySearch jinit_InventorySearch_1(SearchRequest searchRequest)
   {
      {
        jinit_JObject_0();
        jfields_InventorySearch();
        this.searchRequest = searchRequest;
      }
      return this;
   }
   virtual JString searchSingleStaticPage()
   {
      StaticPagesEntity jtemp1;
      Replace jtemp2;
      CommonSeps jtemp3;
      StringValidationUtil jtemp4;
      SearchParams jtemp5;
      AbPathData jtemp6;
      InputOutputTypeData jtemp7;
      Replace jtemp8;
      CommonSeps jtemp9;
      LogConfigTypeFactory jtemp10;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JObject storeFront;
            SearchParams searchParams;
            HashMap columnValueHashMap;
            JString file;
            storeFront = this.searchRequest.getStoreFront();
            searchParams = this.searchRequest.getParams();
            columnValueHashMap = searchParams.get_();
            jtemp3 = CommonSeps_getInstance();
            jtemp2 = (Replace { }).jinit_Replace_2_StringString(JR_lit("-"), jtemp3.SPACE);
            jtemp1 = (StaticPagesEntity { }).jinit_StaticPagesEntity_0();
            file = jtemp1.getFile(((JString)((void * (*)(void *))JR_method(storeFront, "getName"))(storeFront)), jtemp2.all(((JString)(columnValueHashMap.get_(this.basicItemData.KEYWORDS)))));
            jtemp4 = StringValidationUtil_getInstance();
            if (jtemp4.isEmpty(file)) {
                { JString jreturnValue = null; JR_pop(&jtry1); return jreturnValue; }
            } else {
                StringMaker stringBuffer;
                JString filePath;
                stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                stringBuffer.append(((JString)((void * (*)(void *))JR_method(storeFront, "getCurrentHostName"))(storeFront)));
                stringBuffer.append(((JString)((void * (*)(void *))JR_method(storeFront, "getCurrentHostNamePath"))(storeFront)));
                stringBuffer.append(((JString)((void * (*)(void *))JR_method(storeFront, "getStaticPath"))(storeFront)));
                stringBuffer.append(file);
                jtemp5 = this.searchRequest.getParams();
                stringBuffer.append(jtemp5.getEndPage());
                jtemp6 = AbPathData_getInstance();
                stringBuffer.append(jtemp6.EXTENSION_SEP);
                jtemp7 = InputOutputTypeData_getInstance();
                stringBuffer.append(jtemp7.DEFAULT);
                jtemp9 = CommonSeps_getInstance();
                jtemp8 = (Replace { }).jinit_Replace_2_StringString(jtemp9.SPACE, JR_lit("%20"));
                filePath = jtemp8.all(stringBuffer.toString());
                { JString jreturnValue = filePath; JR_pop(&jtry1); return jreturnValue; }
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp10 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp10.PRODUCTSEARCHLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, JR_lit("searchSingleStaticPage"), e);
            }
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Failed retrieve Single Product Page Static")));
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JString searchSingleDynamicPage()
   {
      Integer jtemp11;
      SearchParams jtemp12;
      LogConfigTypeFactory jtemp13;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JString * str;
            str = this.search();
            jtemp12 = this.searchRequest.getParams();
            jtemp11 = jtemp12.getStartPageInt();
            { JString jreturnValue = str[jtemp11.intValue()]; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp13 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp13.PRODUCTSEARCHLOGGINGERROR)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, JR_lit("searchSingleDynamicPage"), e);
            }
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Failed retrieve Single Product Page Dynamically")));
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual JString * search()
   {
        JObject abeClientInformation;
        InventorySearchUtil inventorySearchUtil;
        BasicArrayList vector;
        abeClientInformation = ServiceClientInformationInterfaceFactory_getInstance();
        inventorySearchUtil = InventorySearchUtil_getInstance();
        vector = inventorySearchUtil.getBasicItemIdColumn(this.searchRequest);
        return inventorySearchUtil.search(abeClientInformation, this.searchRequest, vector);
   }
   virtual JString getProduct(JString product)
   {
      InventorySearchProductUtil jtemp14;
        JObject abeClientInformation;
        abeClientInformation = ServiceClientInformationInterfaceFactory_getInstance();
        jtemp14 = InventorySearchProductUtil_getInstance();
        return jtemp14.getProduct(abeClientInformation, this.searchRequest, product);
   }
};


void InventorySearch_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


