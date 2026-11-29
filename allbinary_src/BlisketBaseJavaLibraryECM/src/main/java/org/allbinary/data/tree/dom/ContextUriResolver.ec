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
import "StringMaker"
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

public class ContextUriResolver : JObject
{
public:
   LogUtil logUtil;
   URIResolverStrings uriResolverStrings;
   BasicUriResolver basicURIResolver;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "URIResolver") || JObject::jimplements(jname);
   }

   void jfields_ContextUriResolver()
   {
    this.logUtil = LogUtil_getInstance();
    this.uriResolverStrings = URIResolverStrings_getInstance();
   }
   ContextUriResolver jinit_ContextUriResolver_1(BasicUriResolver basicURIResolver)
   {
      jinit_JObject_0();
      jfields_ContextUriResolver();
      {
        this.basicURIResolver = basicURIResolver;
      }
      return this;
   }
   virtual Source resolve(JString href, JString base)
   {
      FREEBLISKET_PATH_GLOBALS jtemp1;
      FREEBLISKET_PATH_GLOBALS jtemp2;
      AbPathData jtemp3;
      LogConfigTypeFactory jtemp4;
      FREEBLISKET_PATH_GLOBALS jtemp5;
      CryptFileReader jtemp6;
      TransformInfoTemplateData jtemp7;
      TransformInfoTemplateData jtemp8;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            StringMaker stringBuffer;
            AbPath fileAbPath;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(URLGLOBALS_getMainPath());
            jtemp1 = FREEBLISKET_PATH_GLOBALS_getInstance();
            stringBuffer.append(jtemp1.XSLPATH);
            jtemp2 = FREEBLISKET_PATH_GLOBALS_getInstance();
            stringBuffer.append(jtemp2.INSTALLPATH);
            jtemp3 = AbPathData_getInstance();
            stringBuffer.append(jtemp3.SEPARATOR);
            stringBuffer.append(href);
            fileAbPath = (AbFilePath { }).jinit_AbFilePath_1(stringBuffer.toString());
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.XMLLOGGING)) {
                stringBuffer.delete_(0, stringBuffer.length());
                stringBuffer.append(this.uriResolverStrings.ATTEMPT);
                stringBuffer.append(href);
                stringBuffer.append(this.uriResolverStrings.BASE);
                stringBuffer.append(base);
                stringBuffer.append(this.uriResolverStrings.NEW_PATH);
                stringBuffer.append(fileAbPath.toString());
                stringBuffer.append(this.uriResolverStrings.NOTE);
                jtemp5 = FREEBLISKET_PATH_GLOBALS_getInstance();
                stringBuffer.append(jtemp5.XSLPATH);
                stringBuffer.append(this.uriResolverStrings.URL_GLOBAL);
                stringBuffer.append(this.uriResolverStrings.REQUIRED_EXTENSION);
                stringBuffer.append(this.basicURIResolver.getExtension());
                this.logUtil.putF(stringBuffer.toString(), this, this.uriResolverStrings.RESOLVE);
            }
            jtemp7 = TransformInfoTemplateData_getInstance();
            jtemp8 = TransformInfoTemplateData_getInstance();
            jtemp6 = (CryptFileReader { }).jinit_CryptFileReader_2(jtemp7.UNCRYPTED_EXTENSION, jtemp8.ENCRYPTED_EXTENSION);
            { Source jreturnValue = (StreamSource { }).jinit_StreamSource_1(jtemp6.getInputStream(fileAbPath)); JR_pop(&jtry1); return jreturnValue; }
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
      FREEBLISKET_PATH_GLOBALS jtemp9;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            jtemp9 = FREEBLISKET_PATH_GLOBALS_getInstance();
            { JString jreturnValue = JR_concat(JR_ofString(JR_concat(JR_ofString(URLGLOBALS_getMainPath()), JR_ofString(jtemp9.INSTALLPATH))), JR_ofString(this.uriResolverStrings.IMPORT_URL)); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            return JR_lit("ContextUriResolver - Does not work without webapp path should be changed");
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
};


void ContextUriResolver_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


