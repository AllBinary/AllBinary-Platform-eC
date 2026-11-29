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
// package org.allbinary.data.tree.dom.document
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CommonPhoneStrings"
import "DocumentBuilderFactory"
import "DocumentBuilder"
import "Document"
import "InputStream"
import "StringBufferInputStream"

public class DomDocumentHelper : JObject
{
public:
   DomDocumentHelper jinit_DomDocumentHelper_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void DomDocumentHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

void DomDocumentHelper_init()
{
        CommonPhoneStrings commonPhoneStrings;
        JString LIMIT;
        commonPhoneStrings = CommonPhoneStrings_getInstance();
        System_setProperty(JR_lit("jdk.xml.maxElementDepth"), commonPhoneStrings.ZERO);
        System_setProperty(JR_lit("jdk.xml.xpathExprOpLimit"), commonPhoneStrings.ZERO);
        System_setProperty(JR_lit("jdk.xml.xpathTotalOpLimit"), commonPhoneStrings.ZERO);
        LIMIT = JR_lit("500000");
        System_setProperty(JR_lit("jdk.xml.maxGeneralEntitySizeLimit"), LIMIT);
        System_setProperty(JR_lit("jdk.xml.totalEntitySizeLimit"), LIMIT);
}

Document DomDocumentHelper_create_0()
{
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            DocumentBuilderFactory factory;
            DocumentBuilder builder;
            Document document;
            factory = DocumentBuilderFactory_newInstance();
            builder = factory.newDocumentBuilder();
            document = builder.newDocument();
            { Document jreturnValue = document; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            return null;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
}

Document DomDocumentHelper_create_1_InputStream(InputStream inputStream)
{
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            DocumentBuilderFactory factory;
            DocumentBuilder builder;
            Document document;
            factory = DocumentBuilderFactory_newInstance();
            builder = factory.newDocumentBuilder();
            document = builder.parse(inputStream);
            { Document jreturnValue = document; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            JR_throw(e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
}

Document DomDocumentHelper_create_1_String(JString xmlString)
{
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            DocumentBuilderFactory factory;
            DocumentBuilder builder;
            Document document;
            factory = DocumentBuilderFactory_newInstance();
            builder = factory.newDocumentBuilder();
            document = builder.parse((StringBufferInputStream { }).jinit_StringBufferInputStream_1(xmlString));
            { Document jreturnValue = document; JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            JR_throw(e);
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
}


