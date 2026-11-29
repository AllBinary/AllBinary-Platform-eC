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
// package org.allbinary.input.automation.configuration
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "List"
import "InputAutomationModuleConfiguration"
import "File"
import "DomDocumentHelper"
import "Document"
import "FileUtil"
import "AbPath"
import "StringUtil"
import "JAXBContext"
import "Marshaller"
import "DomDocumentFileHelper"
import "FileWrapperUtil"
import "XmlAccessType"

//name="inputAutomationConfiguration", 
public class InputAutomationConfiguration : JObject
{
public:
   LogUtil logUtil;
   bool installed;
   List inputAutomationModuleConfigurationList;

   void jfields_InputAutomationConfiguration()
   {
    this.logUtil = LogUtil_getInstance();
   }
   InputAutomationConfiguration jinit_InputAutomationConfiguration_0()
   {
      jinit_JObject_0();
      jfields_InputAutomationConfiguration();
      {
      }
      return this;
   }
   virtual bool isInstalled()
   {
        return this.installed;
   }
   virtual void setInstalled(bool installed)
   {
        this.installed = installed;
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Installed: ")), JR_ofBool(installed)), this, JR_lit("setIntalled"));
   }
   virtual List getInputAutomationModuleConfigurationList()
   {
        return this.inputAutomationModuleConfigurationList;
   }
   virtual void save()
   {
      FileUtil jtemp1;
      StringUtil jtemp2;
      StringUtil jtemp3;
        Document document;
        File file;
        JAXBContext jaxbContext;
        Marshaller marshaller;
        document = DomDocumentHelper_create_0();
        file = (File { }).jinit_File_1((InputAutomationConfiguration_jclinit(), InputAutomationConfiguration_FILENAME));
        jtemp2 = StringUtil_getInstance();
        jtemp3 = StringUtil_getInstance();
        jtemp1 = FileUtil_getInstance();
        jtemp1.copy_2_AbPathAbPath((AbPath { }).jinit_AbPath_2(file.getAbsolutePath(), jtemp2.EMPTY_STRING), (AbPath { }).jinit_AbPath_2(JR_concat(JR_ofString(file.getAbsolutePath()), JR_ofString(JR_lit(".bak.xml"))), jtemp3.EMPTY_STRING));
        jaxbContext = JAXBContext_newInstance(JR_classOf(class(InputAutomationConfiguration)));
        marshaller = jaxbContext.createMarshaller();
        marshaller.setProperty(Marshaller_JAXB_FORMATTED_OUTPUT, true);
        marshaller.marshal(this, document);
        DomDocumentFileHelper_save(FileWrapperUtil_wrapFile(file), document);
   }
};

JString InputAutomationConfiguration_FILENAME;

void InputAutomationConfiguration_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   InputAutomationConfiguration_FILENAME = JR_lit("InputAutomationConfig.xml");
}

File InputAutomationConfiguration_getFile()
{
        return (File { }).jinit_File_1((InputAutomationConfiguration_jclinit(), InputAutomationConfiguration_FILENAME));
}


