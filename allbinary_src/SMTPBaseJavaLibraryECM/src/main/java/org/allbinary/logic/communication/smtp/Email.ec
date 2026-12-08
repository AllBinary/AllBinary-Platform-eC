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
import "LogUtil"
import "CommonStrings"
import "MimeMessage"
import "Properties"
import "ByteArrayOutputStream"
import "StringValidationUtil"
import "MimeBodyPart"
import "InternetHeaders"
import "Authenticator"
import "InternetAddress"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringUtil"
import "Session"
import "PrintStream"
import "Message"
import "MimeMultipart"
import "MessagingException"
import "StdUtil"
import "HashMap"
import "EmailData"
import "Address"
import "ModDomHelper"
import "Node"
import "Document"

public class Email : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   MimeMessage msg;
   Properties properties;
   ByteArrayOutputStream bs;
   bool isDebug;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "EmailInterface") || !strcmp(jname, "DomNodeInterface") || !strcmp(jname, "DomDocumentMappingInterface") || JObject::jimplements(jname);
   }

   void jfields_Email()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   Email jinit_Email_7(JString from, JString to, JString subject, JString server, JString textBody, JString htmlAttachment, JString contentBase)
   {
      jinit_JObject_0();
      jfields_Email();
      {
        this.isDebug = false;
        this.init_7(from, to, subject, server, textBody, htmlAttachment, contentBase);
      }
      return this;
   }
   Email jinit_Email_8(JString from, JString to, JString subject, JString server, JString textBody, JString htmlAttachment, JString contentBase, bool isDebug)
   {
      jinit_JObject_0();
      jfields_Email();
      {
        this.isDebug = isDebug;
        this.init_7(from, to, subject, server, textBody, htmlAttachment, contentBase);
      }
      return this;
   }
   virtual void init_7(JString from, JString to, JString subject, JString server, JString textBody, JString htmlAttachment, JString contentBase)
   {
      MimeBodyPart jtemp1;
      LogConfigTypeFactory jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            StringValidationUtil stringValidationUtil;
            MimeBodyPart * mimeBodyParts;
            stringValidationUtil = StringValidationUtil_getInstance();
            mimeBodyParts = ((MimeBodyPart *) JR_newArray(sizeof(MimeBodyPart), (!stringValidationUtil.isEmpty(htmlAttachment) ? 2 : 1)));
            mimeBodyParts[0] = (MimeBodyPart { }).jinit_MimeBodyPart_0();
            jtemp1 = mimeBodyParts[0];
            jtemp1.setText(textBody);
            if (!stringValidationUtil.isEmpty(htmlAttachment)) {
                InternetHeaders internetHeaders;
                internetHeaders = (InternetHeaders { }).jinit_InternetHeaders_0();
                internetHeaders.addHeader(JR_lit("Content-Type"), JR_lit("text/html"));
                if (!stringValidationUtil.isEmpty(contentBase)) {
                    internetHeaders.addHeader(JR_lit("Content-Base"), contentBase);
                }
                mimeBodyParts[1] = (MimeBodyPart { }).jinit_MimeBodyPart_2(internetHeaders, htmlAttachment.getBytes());
            }
            this.init_8(server, ((JObject)(null)), (void *)(((InternetAddress *) JR_arrayOfRef(1, (InternetAddress { }).jinit_InternetAddress_1(from)))), (void *)(((InternetAddress *) JR_arrayOfRef(1, (InternetAddress { }).jinit_InternetAddress_1(to)))), (void *)(((InternetAddress *)(null))), (void *)(((InternetAddress *)(null))), subject, (void *)(mimeBodyParts));
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.EMAILLOGGINGERROR)) {
                CommonStrings commonStrings;
                commonStrings = CommonStrings_getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, JR_lit("emailConstructor"), e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void init_8(JString server, JObject authenticator, InternetAddress * addresses_from, InternetAddress * addresses_to, InternetAddress * addresses_cc, InternetAddress * addresses_bcc, JString subject, MimeBodyPart * mimeBodyParts)
   {
      StringUtil jtemp3;
      StringValidationUtil jtemp4;
      LogConfigTypeFactory jtemp5;
      LogConfigTypeFactory jtemp6;
        Session session;
        MimeMultipart mimeMultipart;
        this.properties = (Properties { }).jinit_Properties_0();
        this.properties.put((Email_jclinit(), Email_SMTP_HOST), server);
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JString hostName;
            jtemp3 = StringUtil_getInstance();
            hostName = jtemp3.EMPTY_STRING;
            jtemp4 = StringValidationUtil_getInstance();
            if (jtemp4.isEmpty(hostName)) {
                jtemp5 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.EMAILLOGGINGERROR)) {
                    this.logUtil.putF(JR_lit("Unable to get HostName so using fake"), this, JR_lit("init()"));
                }
                this.properties.put((Email_jclinit(), Email_SMTP_LOCAL_HOST), JR_lit("FakeHostName"));
            }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.EMAILLOGGINGERROR)) {
                this.logUtil.put(JR_lit("Continuing on Exception: Unable to get HostName"), this, JR_lit("init()"), e);
            }
            this.properties.put((Email_jclinit(), Email_SMTP_LOCAL_HOST), JR_lit("FakeHostName"));
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
        if (this.isDebug) {
            this.properties.put((Email_jclinit(), Email_DEBUG), JR_lit("true"));
        }
        session = Session_getInstance2(this.properties, authenticator);
        if (this.isDebug) {
            PrintStream printStream;
            session.setDebug(true);
            this.bs = (ByteArrayOutputStream { }).jinit_ByteArrayOutputStream_0();
            printStream = (PrintStream { }).jinit_PrintStream_1(this.bs);
            session.setDebugOut(printStream);
        }
        this.msg = (MimeMessage { }).jinit_MimeMessage_1(session);
        this.msg.addFrom((void *)(addresses_from));
        this.msg.setRecipients(Message_RecipientType.TO, (void *)(addresses_to));
        this.msg.setRecipients(Message_RecipientType.CC, (void *)(addresses_cc));
        this.msg.setRecipients(Message_RecipientType.BCC, (void *)(addresses_bcc));
        this.msg.setSubject(subject);
        mimeMultipart = (MimeMultipart { }).jinit_MimeMultipart_0();
        { int i; for (i = 0; i < JR_len(mimeBodyParts); i++) {
            mimeMultipart.addBodyPart(mimeBodyParts[i]);
        } }
        this.msg.setContent(mimeMultipart);
   }
   virtual MimeMessage getMimeMessage()
   {
        return this.msg;
   }
   virtual JString getDebugInfo()
   {
        if (this.isDebug) {
            return JR_concat(JR_ofString(JR_lit("More Logging Before This To Standard Out: ")), JR_ofObject(JString_copy(this.bs.toString())));
        } else {
            return JR_lit("Debugging Is Off");
        }
   }
   virtual JString log()
   {
      HashMap jtemp7;
        jtemp7 = this.toHashMap();
        return JR_concat(JR_ofString(JR_lit("\nHashMap: ")), JR_ofString(jtemp7.toString()));
   }
   virtual HashMap toHashMap()
   {
      StdUtil jtemp8;
      Address jtemp9;
      Address jtemp10;
      Address jtemp11;
      Address jtemp12;
      LogConfigTypeFactory jtemp14;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            HashMap hashMap;
            Address * addresses;
            MimeMultipart mimeMultipart;
            jtemp8 = StdUtil_getInstance();
            hashMap = jtemp8.createHashMap();
            hashMap.put((EmailData_jclinit(), EmailData_SERVER), ((JString)(this.properties.get_((Email_jclinit(), Email_SMTP_HOST)))));
            addresses = this.msg.getFrom();
            if (addresses != null) {
                { int index; for (index = 0; index < JR_len(addresses); index++) {
                    jtemp9 = addresses[index];
                    hashMap.put((EmailData_jclinit(), EmailData_FROM), jtemp9.toString());
                } }
            }
            addresses = this.msg.getRecipients(Message_RecipientType.TO);
            if (addresses != null) {
                { int index; for (index = 0; index < JR_len(addresses); index++) {
                    jtemp10 = addresses[index];
                    hashMap.put((EmailData_jclinit(), EmailData_TO), jtemp10.toString());
                } }
            }
            addresses = this.msg.getRecipients(Message_RecipientType.CC);
            if (addresses != null) {
                { int index; for (index = 0; index < JR_len(addresses); index++) {
                    jtemp11 = addresses[index];
                    hashMap.put((EmailData_jclinit(), EmailData_CC), jtemp11.toString());
                } }
            }
            addresses = this.msg.getRecipients(Message_RecipientType.BCC);
            if (addresses != null) {
                { int index; for (index = 0; index < JR_len(addresses); index++) {
                    jtemp12 = addresses[index];
                    hashMap.put((EmailData_jclinit(), EmailData_BCC), jtemp12.toString());
                } }
            }
            hashMap.put((EmailData_jclinit(), EmailData_SUBJECT), this.msg.getSubject());
            mimeMultipart = ((MimeMultipart)(this.msg.getContent()));
            if (mimeMultipart != null) {
                { int index; for (index = 0; index < mimeMultipart.getCount(); index++) {
                    JString content;
                    
                    content = ((JString)(mimeMultipart.getBodyPart(index).getContent()));
                    hashMap.put((EmailData_jclinit(), EmailData_CONTENT), content);
                } }
            }
            { HashMap jreturnValue = hashMap; JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            jtemp14 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp14.EMAILLOGGINGERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("toHashMap()"), e);
            }
            JR_throw(e);
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual Node toXmlNode(Document document)
   {
        Node node;
        node = ModDomHelper_createNameValueNodes_3_DocumentStringHashMap(document, (EmailData_jclinit(), EmailData_NAME), this.toHashMap());
        return node;
   }
   virtual Document toXmlDoc()
   {
      CommonStrings jtemp15;
        jtemp15 = CommonStrings_getInstance();
        JR_throw((Exception { }).jinit_Exception_1(jtemp15.NOT_IMPLEMENTED));
   }
};

JString Email_DEBUG;
JString Email_SMTP_HOST;
JString Email_SMTP_PORT;
JString Email_SMTP_USER;
JString Email_SMTP_RETURN_ADDRESS;
JString Email_SMTP_LOCAL_HOST;

void Email_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   Email_DEBUG = JR_lit("mail.debug");
   
   Email_SMTP_HOST = JR_lit("mail.smtp.host");
   
   Email_SMTP_PORT = JR_lit("mail.smtp.port");
   
   Email_SMTP_USER = JR_lit("mail.smtp.user");
   
   Email_SMTP_RETURN_ADDRESS = JR_lit("mail.from");
   
   Email_SMTP_LOCAL_HOST = JR_lit("mail.smtp.localhost");
}


