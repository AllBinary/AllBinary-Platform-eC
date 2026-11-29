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
// package org.allbinary.data.tree.dom
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "URIResolver"
import "LogUtil"
import "URIResolverStrings"
import "BasicUriResolver"
import "TransformInfoInterface"
import "StringMaker"
import "TransformInfoHttpStoreInterface"
import "URLGLOBALS"
import "FREEBLISKET_PATH_GLOBALS"
import "AbPathData"
import "AbFilePath"
import "AbPath"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StreamSource"
import "CryptFileReader"
import "TransformInfoTemplateData"
import "TransformerException"
import "Source"

public class StoreUriResolver : JObject
{
public:
   LogUtil logUtil;
   URIResolverStrings uriResolverStrings;
   BasicUriResolver basicURIResolver;
   JObject parentTransformInfoInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "URIResolver") || JObject::jimplements(jname);
   }

   void jfields_StoreUriResolver()
   {
    this.logUtil = LogUtil_getInstance();
    this.uriResolverStrings = URIResolverStrings_getInstance();
   }
   StoreUriResolver jinit_StoreUriResolver_2(JObject parentTransformInfoInterface, BasicUriResolver basicURIResolver)
   {
      jinit_JObject_0();
      jfields_StoreUriResolver();
      {
        this.parentTransformInfoInterface = parentTransformInfoInterface;
        this.basicURIResolver = basicURIResolver;
      }
      return this;
   }
   virtual Source resolve(JString href, JString base)
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      FREEBLISKET_PATH_GLOBALS jtemp5;
      AbPathData jtemp6;
      LogConfigTypeFactory jtemp7;
      FREEBLISKET_PATH_GLOBALS jtemp8;
      CryptFileReader jtemp9;
      TransformInfoTemplateData jtemp10;
      TransformInfoTemplateData jtemp11;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            StringMaker stringBuffer;
            JObject transformInfoHttpStoreInterface;
            AbPath fileAbPath;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            transformInfoHttpStoreInterface = ((JObject)(this.parentTransformInfoInterface));
            jtemp5 = FREEBLISKET_PATH_GLOBALS_getInstance();
            jtemp4 = stringBuffer.append(URLGLOBALS_getMainPath());
            jtemp6 = AbPathData_getInstance();
            jtemp3 = jtemp4.append(jtemp5.XSLPATH);
            jtemp2 = jtemp3.append(((JString)((void * (*)(void *))JR_method(transformInfoHttpStoreInterface, "getStoreName"))(transformInfoHttpStoreInterface)));
            jtemp1 = jtemp2.append(jtemp6.SEPARATOR);
            jtemp1.append(href);
            fileAbPath = ((AbPath)((AbFilePath { }).jinit_AbFilePath_1(stringBuffer.toString())));
            jtemp7 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.XMLLOGGING)) {
                stringBuffer.delete_(0, stringBuffer.length());
                stringBuffer.append(this.uriResolverStrings.ATTEMPT);
                stringBuffer.append(href);
                stringBuffer.append(this.uriResolverStrings.BASE);
                stringBuffer.append(base);
                stringBuffer.append(this.uriResolverStrings.NEW_PATH);
                stringBuffer.append(fileAbPath.toString());
                stringBuffer.append(this.uriResolverStrings.NOTE);
                jtemp8 = FREEBLISKET_PATH_GLOBALS_getInstance();
                stringBuffer.append(jtemp8.XSLPATH);
                stringBuffer.append(this.uriResolverStrings.URL_GLOBAL);
                stringBuffer.append(this.uriResolverStrings.REQUIRED_EXTENSION);
                stringBuffer.append(this.basicURIResolver.getExtension());
                this.logUtil.putF(stringBuffer.toString(), this, this.uriResolverStrings.RESOLVE);
            }
            jtemp10 = TransformInfoTemplateData_getInstance();
            jtemp11 = TransformInfoTemplateData_getInstance();
            jtemp9 = (CryptFileReader { }).jinit_CryptFileReader_2(jtemp10.UNCRYPTED_EXTENSION, jtemp11.ENCRYPTED_EXTENSION);
            { Source jreturnValue = (StreamSource { }).jinit_StreamSource_1(jtemp9.getInputStream(fileAbPath)); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(TransformerException))) {
            TransformerException e = (TransformerException)jcaught1;
            JR_throw(e);
            }
            else if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JR_throw((TransformerException { }).jinit_TransformerException_1(e));
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JString toString()
   {
      FREEBLISKET_PATH_GLOBALS jtemp12;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            jtemp12 = FREEBLISKET_PATH_GLOBALS_getInstance();
            { JString jreturnValue = JR_concat(JR_ofString(JR_concat(JR_ofString(URLGLOBALS_getMainPath()), JR_ofString(jtemp12.XSLPATH))), JR_ofString(JR_lit("{Store Name if Any}/{import url}"))); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            return JR_lit("StoreUriResolver - Does not work without webapp path should be changed");
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
};


void StoreUriResolver_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


