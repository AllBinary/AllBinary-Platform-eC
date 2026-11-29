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
import "AbPath"
import "AbFileLocalInputStream"
import "AbFile"
import "DomDocumentHelper"
import "Document"
import "XslHelper"
import "StreamSource"
import "StringBufferInputStream"
import "XmlDocumentHelper"

public class SimpleTransform : JObject
{
public:
   AbPath xsltFilePath;
   AbPath dataFilePath;
   SimpleTransform jinit_SimpleTransform_2(AbPath xsltFilePath, AbPath dataFilePath)
   {
      jinit_JObject_0();
      {
        this.xsltFilePath = xsltFilePath;
        this.dataFilePath = dataFilePath;
      }
      return this;
   }
   virtual JString transform()
   {
      XslHelper jtemp1;
        AbFileLocalInputStream inputStream;
        Document document;
        JString result;
        inputStream = (AbFileLocalInputStream { }).jinit_AbFileLocalInputStream_1(AbFile_createAbFileFromAbPath(this.xsltFilePath));
        document = DomDocumentHelper_create_1_InputStream((AbFileLocalInputStream { }).jinit_AbFileLocalInputStream_1(AbFile_createAbFileFromAbPath(this.dataFilePath)));
        jtemp1 = XslHelper_getInstance();
        result = jtemp1.translate_2_StreamSourceStreamSource((StreamSource { }).jinit_StreamSource_1(inputStream), (StreamSource { }).jinit_StreamSource_1((StringBufferInputStream { }).jinit_StringBufferInputStream_1(XmlDocumentHelper_toString1(document))));
        return result;
   }
};


void SimpleTransform_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


