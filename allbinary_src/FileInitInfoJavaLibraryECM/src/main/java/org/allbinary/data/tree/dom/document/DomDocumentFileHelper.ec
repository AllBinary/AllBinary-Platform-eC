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
import "DomDocumentHelper"
import "AbFileInputStream"
import "Document"
import "AbFile"
import "AbDataOutputStream"
import "StreamUtil"
import "TransformerFactory"
import "Transformer"
import "DOMSource"
import "DataOutputStreamFactory"
import "StreamResult"

public class DomDocumentFileHelper : JObject
{
public:
   DomDocumentFileHelper jinit_DomDocumentFileHelper_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void DomDocumentFileHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

Document DomDocumentFileHelper_createDocument(AbFile xmlFile)
{
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            { Document jreturnValue = DomDocumentHelper_create_1_InputStream(AbFileInputStream_createFromAbFile(xmlFile)); JR_pop(&jtry1); return jreturnValue; }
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

void DomDocumentFileHelper_save(AbFile file, Document document)
{
      StreamUtil jtemp1;
      DataOutputStreamFactory jtemp2;
        AbDataOutputStream dataOutputStream;
        dataOutputStream = null;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            TransformerFactory copyTransformerFactory;
            Transformer copyTransformer;
            DOMSource domSource;
            StreamResult streamResult;
            copyTransformerFactory = TransformerFactory_newInstance();
            copyTransformer = copyTransformerFactory.newTransformer();
            domSource = (DOMSource { }).jinit_DOMSource_1(document);
            if (file.isFile()) {
                file.delete_();
            }
            file.createNewFile();
            jtemp2 = DataOutputStreamFactory_getInstance();
            dataOutputStream = jtemp2.getInstanceForAbFile(file);
            streamResult = (StreamResult { }).jinit_StreamResult_1(dataOutputStream);
            copyTransformer.transform(domSource, streamResult);
            dataOutputStream.flush();
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            JR_throw(e);
            }
            else jrethrow2 = jcaught2;
            }
            jtemp1 = StreamUtil_getInstance();
            jtemp1.close(dataOutputStream);
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
}


