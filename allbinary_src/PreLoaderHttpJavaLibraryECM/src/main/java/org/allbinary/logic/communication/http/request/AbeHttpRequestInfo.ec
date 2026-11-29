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
import "AbeHttpRequestInfoData"
import "CommonSeps"
import "StringUtil"
import "HashMap"
import "Enumeration"
import "HttpServletRequest"
import "StdUtil"
import "BasicArrayListD"
import "BasicArrayList"
import "StringMaker"

public class AbeHttpRequestInfo : JObject
{
public:
   JString NAME;
   AbeHttpRequestInfoData abeHttpRequestInfoData;
   CommonSeps commonSeps;
   JString httpUserAgent;
   JString remoteAddress;
   JString remoteHost;
   JString remoteHostByAddr;
   JString remotePort;
   JString requestedFilePath;

   void jfields_AbeHttpRequestInfo()
   {
    this.NAME = JR_lit("AbeHttpRequestInfo");
    this.abeHttpRequestInfoData = AbeHttpRequestInfoData_getInstance();
    this.commonSeps = CommonSeps_getInstance();
   }
   AbeHttpRequestInfo jinit_AbeHttpRequestInfo_1_HashMap(HashMap hashMap)
   {
      jinit_JObject_0();
      jfields_AbeHttpRequestInfo();
      {
        StringUtil stringUtil;
        stringUtil = StringUtil_getInstance();
        this.httpUserAgent = stringUtil.getNonNull(((JString)(hashMap.get_(this.abeHttpRequestInfoData.HTTP_USER_AGENT))));
        this.remoteAddress = stringUtil.getNonNull(((JString)(hashMap.get_(this.abeHttpRequestInfoData.REMOTE_ADDRESS))));
        this.remoteHost = stringUtil.getNonNull(((JString)(hashMap.get_(this.abeHttpRequestInfoData.REMOTE_HOST))));
        this.remoteHostByAddr = stringUtil.getNonNull(((JString)(hashMap.get_(this.abeHttpRequestInfoData.REMOTE_HOST_BY_ADDRESS))));
        this.remotePort = stringUtil.getNonNull(((JString)(hashMap.get_(this.abeHttpRequestInfoData.REMOTE_PORT))));
        this.requestedFilePath = stringUtil.getNonNull(((JString)(hashMap.get_(this.abeHttpRequestInfoData.REQUEST_FILE_PATH))));
      }
      return this;
   }
   AbeHttpRequestInfo jinit_AbeHttpRequestInfo_1_HttpServletRequest(HttpServletRequest httpServletRequest)
   {
      jinit_JObject_0();
      jfields_AbeHttpRequestInfo();
      {
        StringUtil stringUtil;
        JObject enumuration;
        stringUtil = StringUtil_getInstance();
        this.httpUserAgent = stringUtil.EMPTY_STRING;
        enumuration = httpServletRequest.getHeaderNames();
        while (((bool (*)(void *))JR_method(enumuration, "hasMoreElements"))(enumuration)) {
            JString key;
            JString value;
            key = ((JString)(((JObject)((void * (*)(void *))JR_method(enumuration, "nextElement"))(enumuration))));
            value = httpServletRequest.getHeader(key);
            if (key.indexOf_1(JR_lit("user")) >= 0) {
                this.httpUserAgent = JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("key: ")), JR_ofString(key))), JR_ofString(JR_lit(" value: ")))), JR_ofString(value));
            }
        }
        this.remoteHostByAddr = stringUtil.EMPTY_STRING;
        this.remoteAddress = httpServletRequest.getRemoteAddr();
        this.remoteHost = httpServletRequest.getRemoteHost();
        this.requestedFilePath = httpServletRequest.getServletPath();
        this.remotePort = JR_ofObject(httpServletRequest.getRemotePort());
      }
      return this;
   }
   virtual HashMap toHashMap()
   {
      StdUtil jtemp1;
        HashMap hashMap;
        jtemp1 = StdUtil_getInstance();
        hashMap = jtemp1.createHashMap();
        hashMap.put(this.abeHttpRequestInfoData.HTTP_USER_AGENT, this.httpUserAgent);
        hashMap.put(this.abeHttpRequestInfoData.REMOTE_ADDRESS, this.remoteAddress);
        hashMap.put(this.abeHttpRequestInfoData.REMOTE_HOST, this.remoteHost);
        hashMap.put(this.abeHttpRequestInfoData.REMOTE_HOST_BY_ADDRESS, this.remoteHostByAddr);
        hashMap.put(this.abeHttpRequestInfoData.REMOTE_PORT, this.remotePort);
        hashMap.put(this.abeHttpRequestInfoData.REQUEST_FILE_PATH, this.requestedFilePath);
        return hashMap;
   }
   virtual BasicArrayList toVector()
   {
        BasicArrayList vector;
        vector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        vector.add(this.httpUserAgent);
        vector.add(this.remoteAddress);
        vector.add(this.remoteHost);
        vector.add(this.remoteHostByAddr);
        vector.add(this.remotePort);
        vector.add(this.requestedFilePath);
        return vector;
   }
   virtual JString toString()
   {
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
      StringMaker jtemp10;
      StringMaker jtemp11;
      StringMaker jtemp12;
      StringMaker jtemp13;
      StringMaker jtemp14;
      StringMaker jtemp15;
      StringMaker jtemp16;
      StringMaker jtemp17;
      StringMaker jtemp18;
      StringMaker jtemp19;
      StringMaker jtemp20;
      StringMaker jtemp21;
      StringMaker jtemp22;
      StringMaker jtemp23;
      StringMaker jtemp24;
      StringMaker jtemp25;
      StringMaker jtemp26;
      StringMaker jtemp27;
        jtemp27 = (StringMaker { }).jinit_StringMaker_0();
        jtemp26 = jtemp27.append(this.NAME);
        jtemp25 = jtemp26.append(this.commonSeps.COLON_SEP);
        jtemp24 = jtemp25.append(this.abeHttpRequestInfoData.HTTP_USER_AGENT);
        jtemp23 = jtemp24.append(this.commonSeps.COLON_SEP);
        jtemp22 = jtemp23.append(this.httpUserAgent);
        jtemp21 = jtemp22.append(this.commonSeps.SPACE);
        jtemp20 = jtemp21.append(this.abeHttpRequestInfoData.REMOTE_ADDRESS);
        jtemp19 = jtemp20.append(this.commonSeps.COLON_SEP);
        jtemp18 = jtemp19.append(this.remoteAddress);
        jtemp17 = jtemp18.append(this.commonSeps.SPACE);
        jtemp16 = jtemp17.append(this.abeHttpRequestInfoData.REMOTE_HOST);
        jtemp15 = jtemp16.append(this.commonSeps.COLON_SEP);
        jtemp14 = jtemp15.append(this.remoteHost);
        jtemp13 = jtemp14.append(this.commonSeps.SPACE);
        jtemp12 = jtemp13.append(this.abeHttpRequestInfoData.REMOTE_HOST_BY_ADDRESS);
        jtemp11 = jtemp12.append(this.commonSeps.COLON_SEP);
        jtemp10 = jtemp11.append(this.remoteHostByAddr);
        jtemp9 = jtemp10.append(this.commonSeps.SPACE);
        jtemp8 = jtemp9.append(this.abeHttpRequestInfoData.REMOTE_PORT);
        jtemp7 = jtemp8.append(this.commonSeps.COLON_SEP);
        jtemp6 = jtemp7.append(this.remotePort);
        jtemp5 = jtemp6.append(this.commonSeps.SPACE);
        jtemp4 = jtemp5.append(this.abeHttpRequestInfoData.REQUEST_FILE_PATH);
        jtemp3 = jtemp4.append(this.commonSeps.COLON_SEP);
        jtemp2 = jtemp3.append(this.requestedFilePath);
        return jtemp2.toString();
   }
};


void AbeHttpRequestInfo_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


