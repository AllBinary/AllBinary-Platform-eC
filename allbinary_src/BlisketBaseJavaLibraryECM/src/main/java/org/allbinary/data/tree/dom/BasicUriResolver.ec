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
import "StringMaker"
import "URLGLOBALS"
import "FREEBLISKET_PATH_GLOBALS"
import "AbFilePath"
import "AbPath"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StreamSource"
import "CryptFileReader"
import "TransformInfoTemplateData"
import "TransformerException"
import "Source"

public class BasicUriResolver : JObject
{
public:
   LogUtil logUtil;
   URIResolverStrings uriResolverStrings;
   JString extension;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "URIResolver") || JObject::jimplements(jname);
   }

   void jfields_BasicUriResolver()
   {
    this.logUtil = LogUtil_getInstance();
    this.uriResolverStrings = URIResolverStrings_getInstance();
   }
   BasicUriResolver jinit_BasicUriResolver_1(JString extension)
   {
      jinit_JObject_0();
      jfields_BasicUriResolver();
      {
        this.extension = extension;
      }
      return this;
   }
   virtual JString getExtension()
   {
        return this.extension;
   }
   virtual Source resolve(JString href, JString base)
   {
      FREEBLISKET_PATH_GLOBALS jtemp1;
      LogConfigTypeFactory jtemp2;
      FREEBLISKET_PATH_GLOBALS jtemp3;
      CryptFileReader jtemp4;
      TransformInfoTemplateData jtemp5;
      TransformInfoTemplateData jtemp6;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            StringMaker stringBuffer;
            AbPath abPath;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(URLGLOBALS_getMainPath());
            jtemp1 = FREEBLISKET_PATH_GLOBALS_getInstance();
            stringBuffer.append(jtemp1.XSLPATH);
            stringBuffer.append(href);
            abPath = ((AbPath)((AbFilePath { }).jinit_AbFilePath_1(stringBuffer.toString())));
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.XMLLOGGING)) {
                stringBuffer.delete_(0, stringBuffer.length());
                stringBuffer.append(this.uriResolverStrings.ATTEMPT);
                stringBuffer.append(href);
                stringBuffer.append(this.uriResolverStrings.BASE);
                stringBuffer.append(base);
                stringBuffer.append(this.uriResolverStrings.NEW_PATH);
                stringBuffer.append(abPath.toString());
                stringBuffer.append(this.uriResolverStrings.NOTE);
                jtemp3 = FREEBLISKET_PATH_GLOBALS_getInstance();
                stringBuffer.append(jtemp3.XSLPATH);
                stringBuffer.append(this.uriResolverStrings.URL_GLOBAL);
                stringBuffer.append(this.uriResolverStrings.REQUIRED_EXTENSION);
                stringBuffer.append(this.extension);
                this.logUtil.putF(stringBuffer.toString(), this, this.uriResolverStrings.RESOLVE);
            }
            jtemp5 = TransformInfoTemplateData_getInstance();
            jtemp6 = TransformInfoTemplateData_getInstance();
            jtemp4 = (CryptFileReader { }).jinit_CryptFileReader_2(jtemp5.UNCRYPTED_EXTENSION, jtemp6.ENCRYPTED_EXTENSION);
            { Source jreturnValue = (StreamSource { }).jinit_StreamSource_1(jtemp4.getInputStream(abPath)); JR_pop(&jtry1); return jreturnValue; }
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
      FREEBLISKET_PATH_GLOBALS jtemp7;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(URLGLOBALS_getMainPath());
            jtemp7 = FREEBLISKET_PATH_GLOBALS_getInstance();
            stringBuffer.append(jtemp7.XSLPATH);
            stringBuffer.append(this.uriResolverStrings.IMPORT_URL);
            { JString jreturnValue = stringBuffer.toString(); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            return JR_lit("BasicUriResolver - Does not work without webapp path should be changed");
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
};


void BasicUriResolver_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


