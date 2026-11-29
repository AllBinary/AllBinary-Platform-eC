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
// package org.allbinary.logic.communication.smtp
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DomNodeInterface"
import "LogUtil"
import "CommonStrings"
import "BasicArrayList"
import "BasicArrayListD"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "EmailData"
import "Node"
import "Email"
import "BasicErrorNodeUtil"
import "Document"

public class EmailsNotUsed : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   BasicArrayList emailInfoVector;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || JObject::jimplements(jname);
   }

   void jfields_EmailsNotUsed()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   EmailsNotUsed jinit_EmailsNotUsed_0()
   {
      jinit_JObject_0();
      jfields_EmailsNotUsed();
      {
        this.emailInfoVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
      }
      return this;
   }
   virtual Node toXmlNode(Document document)
   {
      LogConfigTypeFactory jtemp1;
      LogConfigTypeFactory jtemp2;
      LogConfigTypeFactory jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Node node;
            int size;
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.PAYMENT)) {
                this.logUtil.putF(this.commonStrings.START, this, JR_lit("toXmlNode"));
            }
            node = document.createElement((EmailData_jclinit(), EmailData_NAME));
            size = this.emailInfoVector.size();
            { int index; for (index = 0; index < size; index++) {
                Email email;
                Node emailNode;
                email = ((Email)(this.emailInfoVector.get_(index)));
                emailNode = email.toXmlNode(document);
                if (emailNode != null) {
                    node.appendChild(emailNode);
                }
            } }
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.PAYMENT)) {
                this.logUtil.putF(this.commonStrings.END, this, JR_lit("toXmlNode()"));
            }
            { Node jreturnValue = node; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JString error;
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.EMAILLOGGINGERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("toXmlNode()"), e);
            }
            error = JR_lit("Error Processing Order.  Please contact us if error persists.<p/>");
            return BasicErrorNodeUtil_get_(document, error);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void EmailsNotUsed_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


