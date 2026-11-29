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
import "AbEmail"
import "BasicEmailInfo"
import "EmailInfo"
import "Email"
import "MimeMessage"
import "HashMap"
import "Node"
import "Document"

public class BasicEmail : JObject
{
public:
   AbEmail email;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "EmailInterface") || !strcmp(jname, "DomNodeInterface") || !strcmp(jname, "DomDocumentMappingInterface") || JObject::jimplements(jname);
   }
   BasicEmail jinit_BasicEmail_2(EmailInfo emailInfo, JString to)
   {
      jinit_JObject_0();
      {
        BasicEmailInfo basicEmailInfo;
        basicEmailInfo = emailInfo.getBasicEmailInfo();
        
        
        this.email = (AbEmail { }).jinit_AbEmail_7(((JString)((void * (*)(void *))JR_method(basicEmailInfo.getEmailServerConfigurationInterface(), "getSmtpServer"))(basicEmailInfo.getEmailServerConfigurationInterface())), ((JString)((void * (*)(void *))JR_method(basicEmailInfo.getEmailServerConfigurationInterface(), "getAccountName"))(basicEmailInfo.getEmailServerConfigurationInterface())), to, basicEmailInfo.getSubject(), basicEmailInfo.getTextBody(), emailInfo.getHtmlAttachment(), emailInfo.getContentBase());
      }
      return this;
   }
   virtual Email getEmail()
   {
        return ((Email)(this.email.getEmail()));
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
   virtual Document toXmlDoc()
   {
        return this.email.toXmlDoc();
   }
};


void BasicEmail_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


