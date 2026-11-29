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
import "InputAutomationConfiguration"
import "CommonStrings"
import "File"
import "JAXBContext"
import "Unmarshaller"
import "StreamSource"
import "FileInputStream"
import "JAXBElement"
import "List"
import "InputAutomationModuleConfiguration"
import "AbeClientInformationInterface"

public class InputAutomationConfigurationFactory : JObject
{
public:
   LogUtil logUtil;
   InputAutomationConfiguration inputAutomationConfiguration;

   void jfields_InputAutomationConfigurationFactory()
   {
    this.logUtil = LogUtil_getInstance();
    this.inputAutomationConfiguration = null;
   }
   InputAutomationConfigurationFactory jinit_InputAutomationConfigurationFactory_0()
   {
      jinit_JObject_0();
      jfields_InputAutomationConfigurationFactory();
      {
      }
      return this;
   }
   virtual void init(JObject abeClientInformation)
   {
        LogUtil logUtil;
        CommonStrings commonStrings;
        JString INPUT_AUTOMATION_CONFIGURATION;
        File file;
        logUtil = LogUtil_getInstance();
        commonStrings = CommonStrings_getInstance();
        INPUT_AUTOMATION_CONFIGURATION = JR_lit("InputAutomationConfiguration");
        file = InputAutomationConfiguration_getFile();
        if (file.isFile()) {
            JAXBContext jaxbContext;
            Unmarshaller unmarshaller;
            JAXBElement root;
            List inputAutomationModuleConfigurationList;
            logUtil.putF(JR_lit("LoadingConfiguration"), INPUT_AUTOMATION_CONFIGURATION, commonStrings.INIT);
            jaxbContext = JAXBContext_newInstance(JR_classOf(class(InputAutomationConfiguration)));
            unmarshaller = jaxbContext.createUnmarshaller();
            root = unmarshaller.unmarshal((StreamSource { }).jinit_StreamSource_1((FileInputStream { }).jinit_FileInputStream_1(file)), JR_classOf(class(InputAutomationConfiguration)));
            this.inputAutomationConfiguration = ((InputAutomationConfiguration)(root.getValue()));
            inputAutomationModuleConfigurationList = this.inputAutomationConfiguration.getInputAutomationModuleConfigurationList();
            logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("isInstalled: ")), JR_ofBool(this.inputAutomationConfiguration.isInstalled()))), JR_ofString(JR_lit(" inputAutomationModuleConfigurationList: ")))), JR_ofObject(inputAutomationModuleConfigurationList)), INPUT_AUTOMATION_CONFIGURATION, commonStrings.INIT);
            if (inputAutomationModuleConfigurationList != null) {
                int size;
                InputAutomationModuleConfiguration inputAutomationModuleConfiguration;
                size = inputAutomationModuleConfigurationList.size();
                inputAutomationModuleConfiguration = null;
                { int index; for (index = 0; index < size; index++) {
                    inputAutomationModuleConfiguration = inputAutomationModuleConfigurationList.get_(index);
                    inputAutomationModuleConfiguration.init_1(abeClientInformation);
                } }
            }
            logUtil.putF(JR_lit("LoadedConfiguration"), INPUT_AUTOMATION_CONFIGURATION, commonStrings.INIT);
        } else {
            logUtil.putF(JR_lit("New Configuration"), INPUT_AUTOMATION_CONFIGURATION, commonStrings.INIT);
            this.inputAutomationConfiguration = (InputAutomationConfiguration { }).jinit_InputAutomationConfiguration_0();
        }
   }
};

InputAutomationConfigurationFactory InputAutomationConfigurationFactory_instance;

void InputAutomationConfigurationFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   InputAutomationConfigurationFactory_instance = (InputAutomationConfigurationFactory { }).jinit_InputAutomationConfigurationFactory_0();
}

InputAutomationConfigurationFactory InputAutomationConfigurationFactory_getInstance()
{
        return (InputAutomationConfigurationFactory_jclinit(), InputAutomationConfigurationFactory_instance);
}


