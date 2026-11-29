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
import "TransformerFactory"
import "Transformer"
import "OutputStream"
import "StreamSource"
import "StreamResult"
import "URIResolver"
import "ByteArrayOutputStream"
import "Templates"
import "StringBufferInputStream"
import "XmlDocumentHelper"
import "Document"
import "File"

//import org.allbinary.data.tree.dom.document.DomDocumentHelper;
public class XslHelper : JObject
{
public:
   XslHelper jinit_XslHelper_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual OutputStream translate_3_StreamSourceStreamSourceStreamResult(StreamSource xsltStreamSource, StreamSource xmlStreamSource, StreamResult streamResult)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            TransformerFactory transformerFactory;
            Transformer transformer;
            transformerFactory = TransformerFactory_newInstance();
            transformer = transformerFactory.newTransformer(xsltStreamSource);
            transformer.transform(xmlStreamSource, streamResult);
            { OutputStream jreturnValue = streamResult.getOutputStream(); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual OutputStream translate_4(URIResolver resolver, StreamSource xsltStreamSource, StreamSource xmlStreamSource, StreamResult streamResult)
   {
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            TransformerFactory tFactory;
            Transformer transformer;
            tFactory = TransformerFactory_newInstance();
            tFactory.setURIResolver(resolver);
            transformer = tFactory.newTransformer(xsltStreamSource);
            transformer.transform(xmlStreamSource, streamResult);
            { OutputStream jreturnValue = streamResult.getOutputStream(); JR_pop(&jtry2); return jreturnValue; }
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
   virtual JString translateTemplate(Templates templates, StreamSource xmlStreamSource)
   {
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            ByteArrayOutputStream outputStream;
            StreamResult streamResult;
            outputStream = (ByteArrayOutputStream { }).jinit_ByteArrayOutputStream_0();
            streamResult = (StreamResult { }).jinit_StreamResult_1(outputStream);
            
            templates.newTransformer().transform(xmlStreamSource, streamResult);
            
            { JString jreturnValue = streamResult.getOutputStream().toString(); JR_pop(&jtry3); return jreturnValue; }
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
   virtual JString translate_2_StreamSourceDocument(StreamSource xsltStreamSource, Document xmlDocument)
   {
      OutputStream jtemp3;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            ByteArrayOutputStream outputStream;
            outputStream = (ByteArrayOutputStream { }).jinit_ByteArrayOutputStream_0();
            jtemp3 = this.translate_3_StreamSourceStreamSourceStreamResult(xsltStreamSource, (StreamSource { }).jinit_StreamSource_1((StringBufferInputStream { }).jinit_StringBufferInputStream_1(XmlDocumentHelper_toString1(xmlDocument))), (StreamResult { }).jinit_StreamResult_1(outputStream));
            { JString jreturnValue = jtemp3.toString(); JR_pop(&jtry4); return jreturnValue; }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            JR_throw(e);
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   virtual JString translate_2_StreamSourceStreamSource(StreamSource xsltStreamSource, StreamSource xmlStreamSource)
   {
      OutputStream jtemp4;
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            ByteArrayOutputStream outputStream;
            outputStream = (ByteArrayOutputStream { }).jinit_ByteArrayOutputStream_0();
            jtemp4 = this.translate_3_StreamSourceStreamSourceStreamResult(xsltStreamSource, xmlStreamSource, (StreamResult { }).jinit_StreamResult_1(outputStream));
            { JString jreturnValue = jtemp4.toString(); JR_pop(&jtry5); return jreturnValue; }
            JR_pop(&jtry5);
            } else {
            Throwable jcaught5 = jtry5.exception;
            if (JR_isA(jcaught5, class(Exception))) {
            Exception e = (Exception)jcaught5;
            JR_throw(e);
            }
            else jrethrow5 = jcaught5;
            }
            if (jrethrow5 != null) JR_throw(jrethrow5);
        }
   }
   virtual JString translate_3_URIResolverStreamSourceStreamSource(URIResolver resolver, StreamSource xsltStreamSource, StreamSource xmlStreamSource)
   {
      OutputStream jtemp5;
        {
            JR_Frame jtry6;
            Throwable jrethrow6 = null;
            JR_push(&jtry6);
            if (setjmp(jtry6.buf) == 0) {
            ByteArrayOutputStream outputStream;
            outputStream = (ByteArrayOutputStream { }).jinit_ByteArrayOutputStream_0();
            jtemp5 = this.translate_4(resolver, xsltStreamSource, xmlStreamSource, (StreamResult { }).jinit_StreamResult_1(outputStream));
            { JString jreturnValue = jtemp5.toString(); JR_pop(&jtry6); return jreturnValue; }
            JR_pop(&jtry6);
            } else {
            Throwable jcaught6 = jtry6.exception;
            if (JR_isA(jcaught6, class(Exception))) {
            Exception e = (Exception)jcaught6;
            JR_throw(e);
            }
            else jrethrow6 = jcaught6;
            }
            if (jrethrow6 != null) JR_throw(jrethrow6);
        }
   }
   virtual void export(File outputFile, JString xsltFilePath, Document xmlDocument)
   {
        {
            JR_Frame jtry7;
            Throwable jrethrow7 = null;
            JR_push(&jtry7);
            if (setjmp(jtry7.buf) == 0) {
            outputFile.createNewFile();
            this.translate_3_StreamSourceStreamSourceStreamResult((StreamSource { }).jinit_StreamSource_1(xsltFilePath), (StreamSource { }).jinit_StreamSource_1((StringBufferInputStream { }).jinit_StringBufferInputStream_1(XmlDocumentHelper_toString1(xmlDocument))), (StreamResult { }).jinit_StreamResult_1(outputFile));
            JR_pop(&jtry7);
            } else {
            Throwable jcaught7 = jtry7.exception;
            if (JR_isA(jcaught7, class(Exception))) {
            Exception e = (Exception)jcaught7;
            JR_throw(e);
            }
            else jrethrow7 = jcaught7;
            }
            if (jrethrow7 != null) JR_throw(jrethrow7);
        }
   }
};

XslHelper XslHelper_instance;

void XslHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   XslHelper_instance = (XslHelper { }).jinit_XslHelper_0();
}

XslHelper XslHelper_getInstance()
{
        return (XslHelper_jclinit(), XslHelper_instance);
}


