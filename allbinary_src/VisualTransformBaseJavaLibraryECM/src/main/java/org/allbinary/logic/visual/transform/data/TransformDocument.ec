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
// package org.allbinary.logic.visual.transform.data
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TransformDocumentInterface"
import "LogUtil"
import "CommonStrings"
import "Node"
import "Document"
import "DomDocumentHelper"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringMaker"
import "XmlDocumentHelper"

public class TransformDocument : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   Node baseNode;
   Document document;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TransformDocumentInterface") || JObject::jimplements(jname);
   }

   void jfields_TransformDocument()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   TransformDocument jinit_TransformDocument_0()
   {
      LogConfigTypeFactory jtemp1;
      LogConfigTypeFactory jtemp2;
      jinit_JObject_0();
      jfields_TransformDocument();
      {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Node allbinaryNode;
            this.document = DomDocumentHelper_create_0();
            allbinaryNode = this.document.createElement(JR_lit("allbinary"));
            this.baseNode = allbinaryNode;
            this.document.appendChild(this.baseNode);
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.SQLTAGSERROR)) {
                this.logUtil.putF(this.log(), this, this.commonStrings.CONSTRUCTOR);
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
      }
      return this;
   }
   virtual Node getBaseNode()
   {
        return this.baseNode;
   }
   virtual Document getDoc()
   {
        return this.document;
   }
   virtual JString log()
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        if (this.baseNode != null) {
            stringBuffer.append(JR_lit("BaseNode: "));
            stringBuffer.append(this.baseNode.getNodeName());
        } else {
            stringBuffer.append(JR_lit("Log-Error: BaseNode is Null"));
        }
        stringBuffer.append(JR_lit("\nDocument: "));
        stringBuffer.append(XmlDocumentHelper_toString1(this.document));
        return stringBuffer.toString();
   }
};


void TransformDocument_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


