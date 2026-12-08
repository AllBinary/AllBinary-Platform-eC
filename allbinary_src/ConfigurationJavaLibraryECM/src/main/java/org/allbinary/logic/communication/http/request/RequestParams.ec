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
// package org.allbinary.logic.communication.http.request
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "Map"
import "HttpServletRequest"
import "PageContext"
import "RequestData"
import "Node"
import "StringMaker"
import "Set"
import "ModDomHelper"
import "Document"
import "StdUtil"
import "HashMap"

//Note: if request is destroyed or messed up this will not work. Use fileRequestParams
public class RequestParams : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JObject map;
   JString KEY;
   JString VALUE;

   void jfields_RequestParams()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.KEY = JR_lit("Key: ");
    this.VALUE = JR_lit(" Value: ");
   }
   RequestParams jinit_RequestParams_0()
   {
      jinit_JObject_0();
      jfields_RequestParams();
      {
        this.logUtil.putF(JR_lit("New RequestParams Size: 0"), this, this.commonStrings.CONSTRUCTOR);
      }
      return this;
   }
   RequestParams jinit_RequestParams_1_HttpServletRequest(HttpServletRequest request)
   {
      JObject jtemp2;
      jinit_JObject_0();
      jfields_RequestParams();
      {
        this.map = request.getParameterMap();
        jtemp2 = this.getMap();
        
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("RequestParams Size: ")), JR_ofInt(((int (*)(void *))JR_method(((JObject)((void * (*)(void *))JR_method(jtemp2, "keySet"))(jtemp2)), "size"))(((JObject)((void * (*)(void *))JR_method(jtemp2, "keySet"))(jtemp2))))), this, this.commonStrings.CONSTRUCTOR);
      }
      return this;
   }
   RequestParams jinit_RequestParams_1_PageContext(PageContext pageContext)
   {
      JObject jtemp5;
      jinit_JObject_0();
      jfields_RequestParams();
      {
        
        this.map = pageContext.getRequest().getParameterMap();
        jtemp5 = this.getMap();
        
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Request Params Size: ")), JR_ofInt(((int (*)(void *))JR_method(((JObject)((void * (*)(void *))JR_method(jtemp5, "keySet"))(jtemp5)), "size"))(((JObject)((void * (*)(void *))JR_method(jtemp5, "keySet"))(jtemp5))))), this, this.commonStrings.CONSTRUCTOR);
      }
      return this;
   }
   virtual void setMap(JObject map)
   {
        this.map = map;
   }
   virtual JObject getMap()
   {
        return this.map;
   }
   virtual Node toXmlNode(Document document)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Node node;
            StringMaker stringBuffer;
            JObject keys;
            JObject * keyArray;
            int size;
            node = document.createElement((RequestData_jclinit(), RequestData_REQUEST));
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            keys = ((JObject)((void * (*)(void *))JR_method(this.map, "keySet"))(this.map));
            keyArray = ((JObject *)((void * (*)(void *))JR_method(keys, "toArray"))(keys));
            size = JR_len(keyArray);
            { int i; for (i = 0; i < size; i++) {
                JString key;
                JString * values;
                key = ((JString)(keyArray[i]));
                values = ((JString *)(((JObject)((void * (*)(void *, int))JR_method(this.map, "get_"))(this.map, key))));
                stringBuffer.delete_(0, stringBuffer.length());
                stringBuffer.append(this.KEY);
                stringBuffer.append(key);
                stringBuffer.append(this.VALUE);
                stringBuffer.append(values[0]);
                this.logUtil.putF(stringBuffer.toString(), this, JR_lit("toXmlNode(document)"));
                node.appendChild(ModDomHelper_createNameValueNodes_4_DocumentStringStringString(document, (RequestData_jclinit(), RequestData_PARAMETER), JString_copy(key), JString_copy(values[0])));
            } }
            { Node jreturnValue = node; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("toXmlNode(document)"), e);
            return null;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual HashMap toHashMap()
   {
      StdUtil jtemp6;
        HashMap hashMap;
        JObject keys;
        JObject * keyArray;
        int size;
        StringMaker stringBuffer;
        jtemp6 = StdUtil_getInstance();
        hashMap = jtemp6.createHashMap();
        keys = ((JObject)((void * (*)(void *))JR_method(this.map, "keySet"))(this.map));
        keyArray = ((JObject *)((void * (*)(void *))JR_method(keys, "toArray"))(keys));
        size = JR_len(keyArray);
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        { int i; for (i = 0; i < size; i++) {
            JString key;
            JString * values;
            key = ((JString)(keyArray[i]));
            values = ((JString *)(((JObject)((void * (*)(void *, int))JR_method(this.map, "get_"))(this.map, key))));
            hashMap.put(JString_copy(key), JString_copy(values[0]));
        } }
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append(JR_lit("RequestParams: "));
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(this.map, "toString"))(this.map)));
        stringBuffer.append(JR_lit("\ntoHashMap: "));
        stringBuffer.append(hashMap.toString());
        this.logUtil.putF(stringBuffer.toString(), this, JR_lit("toHashMap()"));
        return hashMap;
   }
};


void RequestParams_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


