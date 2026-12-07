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
// package org.allbinary.logic.control.workflow.request
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "Document"
import "StringUtil"
import "DomDocumentHelper"
import "WorkFlowData"
import "Node"
import "WeblisketSession"
import "RequestParams"
import "HashMap"
import "PageContext"
import "StoreFrontData"
import "BasicArrayListD"
import "BasicArrayList"
import "XmlDocumentHelper"
import "Calendar"
import "StdUtil"
import "EntryData"
import "Set"
import "ModDomHelper"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringMaker"

public class BasicWorkFlow : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   Document workFlowDoc;
   JString workFlowName;
   JString storeName;

   void jfields_BasicWorkFlow()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   BasicWorkFlow jinit_BasicWorkFlow_0()
   {
      StringUtil jtemp1;
      WorkFlowData jtemp2;
      jinit_JObject_0();
      jfields_BasicWorkFlow();
      {
        Node workFlowNode;
        jtemp1 = StringUtil_getInstance();
        this.workFlowName = jtemp1.EMPTY_STRING;
        this.workFlowDoc = DomDocumentHelper_create_0();
        jtemp2 = WorkFlowData_getInstance();
        workFlowNode = this.workFlowDoc.createElement(jtemp2.WORKFLOW);
        this.workFlowDoc.appendChild(workFlowNode);
      }
      return this;
   }
   BasicWorkFlow jinit_BasicWorkFlow_2(HashMap hashMap, PageContext pageContext)
   {
      RequestParams jtemp3;
      WorkFlowData jtemp4;
      WorkFlowData jtemp5;
      jinit_JObject_0();
      jfields_BasicWorkFlow();
      {
        WeblisketSession weblisketSession;
        HashMap requestHashMap;
        weblisketSession = (WeblisketSession { }).jinit_WeblisketSession_2_HashMapPageContext(hashMap, pageContext);
        this.storeName = weblisketSession.getStoreName();
        jtemp3 = (RequestParams { }).jinit_RequestParams_1_PageContext(pageContext);
        requestHashMap = jtemp3.toHashMap();
        jtemp4 = WorkFlowData_getInstance();
        this.workFlowName = ((JString)(requestHashMap.get_(jtemp4.NAME)));
        jtemp5 = WorkFlowData_getInstance();
        this.workFlowDoc = DomDocumentHelper_create_1_String(((JString)(requestHashMap.get_(jtemp5.DATA))));
      }
      return this;
   }
   BasicWorkFlow jinit_BasicWorkFlow_1(HashMap hashMap)
   {
      WorkFlowData jtemp6;
      StoreFrontData jtemp7;
      WorkFlowData jtemp8;
      jinit_JObject_0();
      jfields_BasicWorkFlow();
      {
        jtemp6 = WorkFlowData_getInstance();
        this.workFlowName = ((JString)(hashMap.get_(jtemp6.NAME)));
        jtemp7 = StoreFrontData_getInstance();
        this.storeName = ((JString)(hashMap.get_(jtemp7.NAME)));
        jtemp8 = WorkFlowData_getInstance();
        this.workFlowDoc = DomDocumentHelper_create_1_String(((JString)(hashMap.get_(jtemp8.DATA))));
      }
      return this;
   }
   virtual JString getName()
   {
        return this.workFlowName;
   }
   virtual JString getStoreName()
   {
        return this.storeName;
   }
   virtual JObject getKey()
   {
        return ((JObject)(this.getName()));
   }
   virtual BasicArrayList toVector()
   {
      Long jtemp9;
        BasicArrayList values;
        Calendar calendar;
        JString time;
        values = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        values.add(this.workFlowName);
        values.add(this.storeName);
        values.add(XmlDocumentHelper_toString1(this.workFlowDoc));
        calendar = Calendar_getInstance();
        jtemp9 = (Long { }).jinit_Long_1(calendar.getTimeInMillis());
        time = JString_copy(jtemp9.toString());
        values.add(time);
        values.add(time);
        return values;
   }
   virtual HashMap toHashMap()
   {
      StdUtil jtemp10;
      WorkFlowData jtemp11;
      StoreFrontData jtemp12;
      WorkFlowData jtemp13;
      Long jtemp14;
      EntryData jtemp15;
        HashMap hashMap;
        Calendar calendar;
        JString time;
        jtemp10 = StdUtil_getInstance();
        hashMap = jtemp10.createHashMap();
        jtemp11 = WorkFlowData_getInstance();
        hashMap.put(jtemp11.NAME, this.workFlowName);
        jtemp12 = StoreFrontData_getInstance();
        hashMap.put(jtemp12.NAME, this.storeName);
        jtemp13 = WorkFlowData_getInstance();
        hashMap.put(jtemp13.DATA, XmlDocumentHelper_toString1(this.workFlowDoc));
        calendar = Calendar_getInstance();
        jtemp14 = (Long { }).jinit_Long_1(calendar.getTimeInMillis());
        time = JString_copy(jtemp14.toString());
        jtemp15 = EntryData_getInstance();
        hashMap.put(jtemp15.LASTMODIFIED, time);
        return hashMap;
   }
   virtual Node toXmlNode(Document document)
   {
      WorkFlowData jtemp16;
      LogConfigTypeFactory jtemp17;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            HashMap hashMap;
            JObject keySet;
            Node node;
            JObject * nameArray;
            int size;
            hashMap = this.toHashMap();
            keySet = hashMap.keySet();
            jtemp16 = WorkFlowData_getInstance();
            node = document.createElement(jtemp16.WORKFLOW);
            nameArray = ((JObject *)((void * (*)(void *))JR_method(keySet, "toArray"))(keySet));
            size = JR_len(nameArray);
            { int index; for (index = 0; index < size; index++) {
                JString name;
                JString value;
                name = ((JString)(nameArray[index]));
                value = ((JString)(hashMap.get_(name)));
                node.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringString(document, name, value));
            } }
            { Node jreturnValue = node; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp17 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp17.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("toXmlNode()"), e);
            }
            return null;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual Document toXmlDoc()
   {
      LogConfigTypeFactory jtemp18;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            { Document jreturnValue = this.workFlowDoc; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp18 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp18.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("toXmlDoc()"), e);
            }
            return null;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual Boolean isValid()
   {
      LogConfigTypeFactory jtemp19;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            Boolean returnBoolean;
            returnBoolean = true;
            if (this.workFlowName == null) {
                returnBoolean = false;
            }
            { Boolean jreturnValue = returnBoolean; JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            jtemp19 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp19.SQLTAGSERROR)) {
                this.logUtil.put(JR_lit("Failed to validate"), this, this.commonStrings.IS_VALID, e);
            }
            return false;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual JString validationInfo()
   {
      LogConfigTypeFactory jtemp20;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            if (this.workFlowName == null) {
                stringBuffer.append(JR_lit("No WorkFlow name specified."));
            }
            { JString jreturnValue = stringBuffer.toString(); JR_pop(&jtry4); return jreturnValue; }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            jtemp20 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp20.VIEWERROR)) {
                this.logUtil.put(JR_lit("Failed to generate validation error info"), this, JR_lit("validationInfo()"), e);
            }
            return JR_lit("Error Getting Validation Info");
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   virtual Document toValidationInfoDoc()
   {
        return null;
   }
   virtual Node toValidationInfoNode(Document document)
   {
        return null;
   }
};


void BasicWorkFlow_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


