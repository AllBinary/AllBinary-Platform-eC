/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
import "LogUtil"
import "BooleanFactory"
import "TransformerFactory"
import "Transformer"
import "OutputKeys"
import "CharacterSetData"
import "TransformerConfigurationException"
import "InputSource"
import "StringReader"
import "DocumentBuilderFactory"
import "Document"
import "StringWriter"
import "Writer"
import "DOMSource"
import "StreamResult"
import "ByteArrayOutputStream"

public class XmlDocumentHelper : JObject
{
public:
   LogUtil logUtil;
   JString INDENT_NUMBER;
   int indent;
   bool ignoreDeclaration;

   void jfields_XmlDocumentHelper()
   {
    this.logUtil = LogUtil_getInstance();
    this.INDENT_NUMBER = JR_lit("indent-number");
   }
   XmlDocumentHelper jinit_XmlDocumentHelper_0()
   {
      jinit_JObject_0();
      jfields_XmlDocumentHelper();
      {
        this.init(4, true);
      }
      return this;
   }
   virtual void init(int indent, bool ignoreDeclaration)
   {
        this.indent = indent;
        this.ignoreDeclaration = ignoreDeclaration;
   }
   Transformer createTransformer_2(int indent, bool ignoreDeclaration)
   {
      CharacterSetData jtemp1;
        BooleanFactory booleanFactory;
        TransformerFactory transformerFactory;
        Transformer transformer;
        booleanFactory = BooleanFactory_getInstance();
        transformerFactory = TransformerFactory_newInstance();
        transformerFactory.setAttribute(this.INDENT_NUMBER, indent);
        transformer = transformerFactory.newTransformer();
        jtemp1 = CharacterSetData_getInstance();
        transformer.setOutputProperty(OutputKeys_ENCODING, jtemp1.UTF_8);
        transformer.setOutputProperty(OutputKeys_OMIT_XML_DECLARATION, (ignoreDeclaration ? booleanFactory.YES : booleanFactory.NO));
        transformer.setOutputProperty(OutputKeys_INDENT, booleanFactory.YES);
        return transformer;
   }
   virtual Transformer createTransformer_0()
   {
        int currentIndent;
        bool currentIgnoreDeclaration;
        currentIndent = 0;
        currentIgnoreDeclaration = false;
        JR_monitorEnter(this);
        {
            currentIndent = this.indent;
            currentIgnoreDeclaration = this.ignoreDeclaration;
        }
        JR_monitorExit(this);
        return this.createTransformer_2(currentIndent, currentIgnoreDeclaration);
   }
   virtual JString format(JString xmlString)
   {
        return this.formatWithTransformer(xmlString, this.createTransformer_0());
   }
   virtual JString formatWithTransformer(JString xmlString, Transformer transformer)
   {
        InputSource src;
        Document document;
        Writer out;
        src = (InputSource { }).jinit_InputSource_1((StringReader { }).jinit_StringReader_1(xmlString));
        
        
        document = DocumentBuilderFactory_newInstance().newDocumentBuilder().parse(src);
        out = (StringWriter { }).jinit_StringWriter_0();
        transformer.transform((DOMSource { }).jinit_DOMSource_1(document), (StreamResult { }).jinit_StreamResult_1(out));
        return out.toString();
   }
};

XmlDocumentHelper XmlDocumentHelper_instance;

void XmlDocumentHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   XmlDocumentHelper_instance = (XmlDocumentHelper { }).jinit_XmlDocumentHelper_0();
}

XmlDocumentHelper XmlDocumentHelper_getInstance()
{
        return (XmlDocumentHelper_jclinit(), XmlDocumentHelper_instance);
}

JString XmlDocumentHelper_toString1(Document document)
{
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            DOMSource domSource;
            ByteArrayOutputStream byteArrayOutputStream;
            StreamResult streamResult;
            TransformerFactory copyTransformerFactory;
            Transformer copyTransformer;
            domSource = (DOMSource { }).jinit_DOMSource_1(document);
            byteArrayOutputStream = (ByteArrayOutputStream { }).jinit_ByteArrayOutputStream_0();
            streamResult = (StreamResult { }).jinit_StreamResult_1(byteArrayOutputStream);
            copyTransformerFactory = TransformerFactory_newInstance();
            copyTransformer = copyTransformerFactory.newTransformer();
            copyTransformer.transform(domSource, streamResult);
            { JString jreturnValue = byteArrayOutputStream.toString(); JR_pop(&jtry1); return jreturnValue; }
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


