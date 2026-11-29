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
// package org.allbinary.logic.visual.transform
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicTransformerInterface"
import "LogUtil"
import "CommonStrings"
import "TransformInfoInterface"
import "InputStream"
import "URIResolver"
import "StreamSource"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "XslHelper"
import "StringBufferInputStream"
import "TransformInfoObjectConfigGeneratorFactory"
import "TransformInfoObjectConfigGenerator"

public class AbTransformer : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JObject transformInfoInterface;
   InputStream inputStream;
   URIResolver uriResolver;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "BasicTransformerInterface") || !strcmp(jname, "CompositeTransformInfoInterface") || JObject::jimplements(jname);
   }

   void jfields_AbTransformer()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   AbTransformer jinit_AbTransformer_1(JObject transformInfoInterface)
   {
      jinit_JObject_0();
      jfields_AbTransformer();
      {
        this.transformInfoInterface = transformInfoInterface;
      }
      return this;
   }
   virtual JObject getTransformInfoInterface()
   {
        return this.transformInfoInterface;
   }
   virtual void setInputStream(InputStream inputStream)
   {
        this.inputStream = inputStream;
   }
   virtual void setURIResolver(URIResolver uriResolver)
   {
        this.uriResolver = uriResolver;
   }
   virtual InputStream getInputStream()
   {
        return this.inputStream;
   }
   virtual URIResolver getURIResolver()
   {
        return this.uriResolver;
   }
   virtual StreamSource getStreamSource()
   {
        return (StreamSource { }).jinit_StreamSource_1(this.getInputStream());
   }
   virtual JString translate(JString xmlDocumentStr)
   {
      LogConfigTypeFactory jtemp1;
      XslHelper jtemp2;
      LogConfigTypeFactory jtemp3;
      TransformInfoObjectConfigGeneratorFactory jtemp4;
      LogConfigTypeFactory jtemp5;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JString result;
            TransformInfoObjectConfigGenerator transformInfoObjectConfigGeneratorInterface;
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.XMLLOGGING)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("xml: \n")), JR_ofString(xmlDocumentStr)), this, JR_lit("translate(String xmlDocumentStr)"));
            }
            if (this.getURIResolver() == null) {
                JR_throw((Exception { }).jinit_Exception_1(JR_lit("No URIResolver")));
            }
            jtemp2 = XslHelper_getInstance();
            result = jtemp2.translate_3_URIResolverStreamSourceStreamSource(this.getURIResolver(), (StreamSource { }).jinit_StreamSource_1(this.getInputStream()), (StreamSource { }).jinit_StreamSource_1((StringBufferInputStream { }).jinit_StringBufferInputStream_1(xmlDocumentStr)));
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.XSLLOGGING)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("translated xml: ")), JR_ofString(result)), this, JR_lit("translate(String xmlDocumentStr)"));
            }
            jtemp4 = TransformInfoObjectConfigGeneratorFactory_getInstance();
            transformInfoObjectConfigGeneratorInterface = jtemp4.getInstance1(this.getTransformInfoInterface());
            { JString jreturnValue = transformInfoObjectConfigGeneratorInterface.process(result); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.VIEWERROR)) {
                this.logUtil.put(((JString)((void * (*)(void *))JR_method(this.transformInfoInterface, "log"))(this.transformInfoInterface)), this, JR_lit("translate(document)"), e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void AbTransformer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


