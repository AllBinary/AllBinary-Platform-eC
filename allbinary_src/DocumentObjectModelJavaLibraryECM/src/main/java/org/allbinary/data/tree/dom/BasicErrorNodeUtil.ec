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
import "ErrorData"
import "Node"
import "ModDomHelper"
import "Document"

public class BasicErrorNodeUtil : JObject
{
public:
   BasicErrorNodeUtil jinit_BasicErrorNodeUtil_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void BasicErrorNodeUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

Node BasicErrorNodeUtil_get_(Document document, JString errorText)
{
      ErrorData jtemp1;
      ErrorData jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Node node;
            jtemp1 = ErrorData_getInstance();
            node = document.createElement(jtemp1.NAME);
            jtemp2 = ErrorData_getInstance();
            node.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringString(document, jtemp2.TEXT, errorText));
            { Node jreturnValue = node; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Error Node Creation Failure")));
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
}


