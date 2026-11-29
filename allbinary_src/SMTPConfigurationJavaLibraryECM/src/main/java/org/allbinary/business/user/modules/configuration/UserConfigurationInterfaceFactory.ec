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
// package org.allbinary.business.user.modules.configuration
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DomSearchHelper"
import "UserConfigurationData"
import "Node"
import "UserConfigurationView"
import "UserConfigurationInterface"
import "Document"
import "AbPath"
import "URLGLOBALS"
import "FREEBLISKET_PATH_GLOBALS"
import "AbPathData"
import "CryptFileReader"
import "DomDocumentHelper"
import "UserRole"
import "UserConfiguration"

public class UserConfigurationInterfaceFactory : JObject
{
public:
   UserConfigurationInterfaceFactory jinit_UserConfigurationInterfaceFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JString UserConfigurationInterfaceFactory_configurationName;

void UserConfigurationInterfaceFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   UserConfigurationInterfaceFactory_configurationName = JR_lit("DefaultUserConfiguration");
}

JObject UserConfigurationInterfaceFactory_getInstance_1_Document(Document document)
{
      UserConfigurationView jtemp1;
        Node configurationNode;
        configurationNode = DomSearchHelper_getNode((UserConfigurationData_jclinit(), UserConfigurationData_NAME), document.getChildNodes());
        jtemp1 = (UserConfigurationView { }).jinit_UserConfigurationView_1_Node(configurationNode);
        return ((JObject)(jtemp1.getUserConfigurationInterface()));
}

JObject UserConfigurationInterfaceFactory_getInstance_1_UserRole(UserRole userRole)
{
      FREEBLISKET_PATH_GLOBALS jtemp2;
      AbPathData jtemp3;
      CryptFileReader jtemp4;
        AbPath abPath;
        JString documentString;
        Document document;
        jtemp3 = AbPathData_getInstance();
        jtemp2 = FREEBLISKET_PATH_GLOBALS_getInstance();
        abPath = (AbPath { }).jinit_AbPath_2(JR_concat(JR_ofString(URLGLOBALS_getMainPath()), JR_ofString(jtemp2.USERCONFIGURATIONPATH)), JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString((UserConfigurationInterfaceFactory_jclinit(), UserConfigurationInterfaceFactory_configurationName)), JR_ofString(userRole.toString()))), JR_ofString(jtemp3.EXTENSION_SEP))), JR_ofString((UserConfigurationData_jclinit(), UserConfigurationData_UNCRYPTED_EXTENSION))));
        jtemp4 = (CryptFileReader { }).jinit_CryptFileReader_2((UserConfigurationData_jclinit(), UserConfigurationData_UNCRYPTED_EXTENSION), (UserConfigurationData_jclinit(), UserConfigurationData_ENCRYPTED_EXTENSION));
        documentString = jtemp4.get_(abPath);
        document = DomDocumentHelper_create_1_String(documentString);
        return UserConfigurationInterfaceFactory_getInstance_1_Document(document);
}

JObject UserConfigurationInterfaceFactory_getInstance()
{
        return (UserConfiguration { }).jinit_UserConfiguration_0();
}


