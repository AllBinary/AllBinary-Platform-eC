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
import "EmailInterface"
import "Email"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "MimeMessage"
import "HashMap"
import "Node"
import "Document"

public class AbEmail : JObject
{
public:
   Email email;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "EmailInterface") || !strcmp(jname, "DomNodeInterface") || !strcmp(jname, "DomDocumentMappingInterface") || JObject::jimplements(jname);
   }
   AbEmail jinit_AbEmail_7(JString server, JString from, JString to, JString subject, JString textBody, JString htmlAttachment, JString contentBase)
   {
      LogConfigTypeFactory jtemp1;
      jinit_JObject_0();
      {
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.EMAILLOGGINGERROR)) {
            this.email = (Email { }).jinit_Email_8(from, to, subject, server, textBody, htmlAttachment, contentBase, true);
        } else {
            this.email = (Email { }).jinit_Email_7(from, to, subject, server, textBody, htmlAttachment, contentBase);
        }
      }
      return this;
   }
   virtual MimeMessage getMimeMessage()
   {
        return this.email.getMimeMessage();
   }
   virtual JString getDebugInfo()
   {
        return this.email.getDebugInfo();
   }
   virtual JString log()
   {
        return this.email.log();
   }
   virtual HashMap toHashMap()
   {
        return this.email.toHashMap();
   }
   virtual Node toXmlNode(Document document)
   {
        return this.email.toXmlNode(document);
   }
   virtual Email getEmail()
   {
        return ((Email)(this.email));
   }
   virtual Document toXmlDoc()
   {
        return this.email.toXmlDoc();
   }
};


void AbEmail_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


