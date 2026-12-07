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
// package org.allbinary.business.user.modules
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "UserInterface"
import "LogUtil"
import "UserRole"
import "Password"
import "UserConfigurationInterface"
import "UserConfigurationInterfaceFactory"
import "StringUtil"
import "RequestParams"
import "HttpServletRequest"
import "HashMap"
import "UserName"
import "UserData"
import "StringValidationUtil"
import "WeblisketSessionData"
import "EntryData"
import "UserRoleB"
import "UserRoleData"
import "StoreFrontData"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "CommonStrings"
import "StringMaker"
import "BasicArrayListD"
import "BasicArrayList"
import "UserConfigurationDomDocumentMapping"
import "Calendar"
import "StdUtil"
import "WeblisketSessionInterface"
import "Document"
import "Node"

public class User : JObject
{
public:
   LogUtil logUtil;
   JString userName;
   JString prefixName;
   JString firstName;
   JString lastName;
   JString middleName;
   JString suffixName;
   JString company;
   JString positionAtCompany;
   JString mainEmail;
   JString secondaryEmail;
   JString homePhone;
   JString cellPhone;
   JString workPhone;
   JString otherContact;
   JString electronicDevice;
   JString fax;
   UserRole role;
   JString encryption;
   JString secret;
   Password password;
   JString enable;
   JString permissions;
   JObject userConfigurationInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "UserInterface") || !strcmp(jname, "TableMappingInterface") || !strcmp(jname, "ValidationInterface") || JObject::jimplements(jname);
   }

   void jfields_User()
   {
    this.logUtil = LogUtil_getInstance();
   }
   User jinit_User_0()
   {
      StringUtil jtemp1;
      jinit_JObject_0();
      jfields_User();
      {
        this.userConfigurationInterface = UserConfigurationInterfaceFactory_getInstance();
        jtemp1 = StringUtil_getInstance();
        this.password = (Password { }).jinit_Password_1(jtemp1.EMPTY_STRING);
      }
      return this;
   }
   User jinit_User_1_HttpServletRequest(HttpServletRequest request)
   {
      RequestParams jtemp2;
      jinit_JObject_0();
      jfields_User();
      {
        jtemp2 = (RequestParams { }).jinit_RequestParams_1_HttpServletRequest(request);
        this.getFormData(jtemp2.toHashMap());
        this.userConfigurationInterface = UserConfigurationInterfaceFactory_getInstance1(this.getRole());
      }
      return this;
   }
   User jinit_User_1_HashMap(HashMap userHashMap)
   {
      jinit_JObject_0();
      jfields_User();
      {
        this.getFormData(userHashMap);
        this.userConfigurationInterface = UserConfigurationInterfaceFactory_getInstance1(this.getRole());
      }
      return this;
   }
   virtual void getFormData(HashMap userHashMap)
   {
      UserName jtemp3;
      EntryData jtemp4;
      StoreFrontData jtemp5;
      StoreFrontData jtemp6;
      EntryData jtemp7;
        StringUtil stringUtil;
        JString passwordString;
        StringValidationUtil stringValidationUtil;
        JString encryption;
        JString secret;
        jtemp3 = (UserName { }).jinit_UserName_1(userHashMap);
        this.userName = jtemp3.get_();
        stringUtil = StringUtil_getInstance();
        passwordString = stringUtil.getNonNull(((JString)(userHashMap.get_((UserData_jclinit(), UserData_PASSWORD)))));
        stringValidationUtil = StringValidationUtil_getInstance();
        if (stringValidationUtil.isEmpty(this.userName) && stringValidationUtil.isEmpty(passwordString)) {
            this.userName = stringUtil.getNonNull(((JString)(userHashMap.get_((WeblisketSessionData_jclinit(), WeblisketSessionData_REMOVABLEUSERNAME)))));
            passwordString = stringUtil.getNonNull(((JString)(userHashMap.get_((WeblisketSessionData_jclinit(), WeblisketSessionData_REMOVABLEPASSWORD)))));
        }
        jtemp4 = EntryData_getInstance();
        encryption = stringUtil.getNonNull(((JString)(userHashMap.get_(jtemp4.ENCRYPTION))));
        secret = stringUtil.getNonNull(((JString)(userHashMap.get_((UserData_jclinit(), UserData_SECRET)))));
        this.password = (Password { }).jinit_Password_1(passwordString);
        this.prefixName = stringUtil.getNonNull(((JString)(userHashMap.get_((UserData_jclinit(), UserData_PREFIXNAME)))));
        this.firstName = stringUtil.getNonNull(((JString)(userHashMap.get_((UserData_jclinit(), UserData_FIRSTNAME)))));
        this.lastName = stringUtil.getNonNull(((JString)(userHashMap.get_((UserData_jclinit(), UserData_LASTNAME)))));
        this.middleName = stringUtil.getNonNull(((JString)(userHashMap.get_((UserData_jclinit(), UserData_MIDDLENAME)))));
        this.suffixName = stringUtil.getNonNull(((JString)(userHashMap.get_((UserData_jclinit(), UserData_SUFFIXNAME)))));
        this.company = stringUtil.getNonNull(((JString)(userHashMap.get_((UserData_jclinit(), UserData_COMPANY)))));
        this.positionAtCompany = stringUtil.getNonNull(((JString)(userHashMap.get_((UserData_jclinit(), UserData_POSITIONATCOMPANY)))));
        this.mainEmail = stringUtil.getNonNull(((JString)(userHashMap.get_((UserData_jclinit(), UserData_MAINEMAIL)))));
        this.secondaryEmail = stringUtil.getNonNull(((JString)(userHashMap.get_((UserData_jclinit(), UserData_SECONDARYEMAIL)))));
        this.homePhone = stringUtil.getNonNull(((JString)(userHashMap.get_((UserData_jclinit(), UserData_HOMEPHONE)))));
        this.cellPhone = stringUtil.getNonNull(((JString)(userHashMap.get_((UserData_jclinit(), UserData_CELLPHONE)))));
        this.workPhone = stringUtil.getNonNull(((JString)(userHashMap.get_((UserData_jclinit(), UserData_WORKPHONE)))));
        this.otherContact = stringUtil.getNonNull(((JString)(userHashMap.get_((UserData_jclinit(), UserData_OTHERCONTACT)))));
        this.electronicDevice = stringUtil.getNonNull(((JString)(userHashMap.get_((UserData_jclinit(), UserData_ELECTRONICDEVICE)))));
        this.fax = stringUtil.getNonNull(((JString)(userHashMap.get_((UserData_jclinit(), UserData_FAX)))));
        this.role = UserRoleB_getRole(((JString)(userHashMap.get_((UserRoleData_jclinit(), UserRoleData_NAME).toString()))));
        this.permissions = stringUtil.getNonNull(((JString)(userHashMap.get_((UserData_jclinit(), UserData_PERMISSIONS)))));
        jtemp5 = StoreFrontData_getInstance();
        if (!stringValidationUtil.isEmpty(this.permissions) && this.permissions.compareTo(jtemp5.NAME) == 0) {
            jtemp6 = StoreFrontData_getInstance();
        this.permissions = stringUtil.getNonNull(((JString)(userHashMap.get_(jtemp6.NAME))));
        } else if (this.permissions == null) {
            this.permissions = JR_lit("No Permissions");
        }
        jtemp7 = EntryData_getInstance();
        this.enable = stringUtil.getNonNull(((JString)(userHashMap.get_(jtemp7.ENABLE))));
   }
   virtual Boolean isValid()
   {
      Boolean jtemp8;
      UserName jtemp9;
      Boolean jtemp10;
      LogConfigTypeFactory jtemp11;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Boolean valid;
            StringValidationUtil stringValidationUtil;
            valid = true;
            jtemp9 = UserName_getInstance();
            jtemp8 = jtemp9.isValid_1(this.userName);
            if (!jtemp8.booleanValue()) {
                valid = false;
            }
            jtemp10 = this.password.isValid();
            if (!jtemp10.booleanValue()) {
                valid = false;
            }
            stringValidationUtil = StringValidationUtil_getInstance();
            if (!stringValidationUtil.isValidRequired(this.firstName, 1, (UserData_jclinit(), UserData_MAXLEN))) {
                valid = false;
            }
            if (!stringValidationUtil.isValidRequired(this.lastName, 1, (UserData_jclinit(), UserData_MAXLEN))) {
                valid = false;
            }
            if (!stringValidationUtil.isValidRequired(this.mainEmail, 1, (UserData_jclinit(), UserData_MAXLEN)) || this.mainEmail.indexOf_1(JR_lit("@")) == -1) {
                valid = false;
            }
            { Boolean jreturnValue = valid; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp11 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp11.VALIDATIONERROR)) {
                CommonStrings commonStrings;
                commonStrings = CommonStrings_getInstance();
                this.logUtil.put(JR_lit("Failed to validate form"), this, commonStrings.IS_VALID, e);
            }
            return false;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JString validationInfo()
   {
      LogConfigTypeFactory jtemp12;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            StringValidationUtil stringValidationUtil;
            StringMaker stringBuffer;
            stringValidationUtil = StringValidationUtil_getInstance();
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(UserName_getValidationInfo(this.userName));
            stringBuffer.append(this.password.getValidationInfo());
            if (!stringValidationUtil.isValidRequired(this.firstName, 1, (UserData_jclinit(), UserData_MAXLEN))) {
                stringBuffer.append(JR_lit("Please enter a valid First Name.<br />"));
            }
            if (!stringValidationUtil.isValidRequired(this.lastName, 1, (UserData_jclinit(), UserData_MAXLEN))) {
                stringBuffer.append(JR_lit("Please enter a valid Last Name.<br />"));
            }
            if (!stringValidationUtil.isValidRequired(this.mainEmail, 1, (UserData_jclinit(), UserData_MAXLEN)) || this.mainEmail.indexOf_1(JR_lit("@")) == -1) {
                stringBuffer.append(JR_lit("Please enter a valid email address.<br />"));
            }
            { JString jreturnValue = stringBuffer.toString(); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp12 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp12.SQLTAGSERROR)) {
                this.logUtil.put(JR_lit("Failed to generate validation error info"), this, JR_lit("validationInfo()"), e);
            }
            return JR_lit("Error Validating Form");
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual void setUserName(JString value)
   {
        this.userName = value;
   }
   virtual void setPrefixName(JString value)
   {
        this.prefixName = value;
   }
   virtual void setFirstName(JString value)
   {
        this.firstName = value;
   }
   virtual void setLastName(JString value)
   {
        this.lastName = value;
   }
   virtual void setMiddleName(JString value)
   {
        this.middleName = value;
   }
   virtual void setSuffixName(JString value)
   {
        this.suffixName = value;
   }
   virtual void setCompany(JString value)
   {
        this.company = value;
   }
   virtual void setPositionAtCompany(JString value)
   {
        this.positionAtCompany = value;
   }
   virtual void setMainEmail(JString value)
   {
        this.mainEmail = value;
   }
   virtual void setSecondaryEmail(JString value)
   {
        this.secondaryEmail = value;
   }
   virtual void setHomePhone(JString value)
   {
        this.homePhone = value;
   }
   virtual void setCellPhone(JString value)
   {
        this.cellPhone = value;
   }
   virtual void setWorkPhone(JString value)
   {
        this.workPhone = value;
   }
   virtual void setOtherContact(JString value)
   {
        this.otherContact = value;
   }
   virtual void setElectronicContact(JString value)
   {
        this.electronicDevice = value;
   }
   virtual void setFax(JString value)
   {
        this.fax = value;
   }
   virtual void setRole(UserRole role)
   {
        this.role = role;
   }
   virtual void setPermissions(JString value)
   {
        this.permissions = value;
   }
   virtual void setEncryption(JString value)
   {
        this.encryption = value;
   }
   virtual void setSecret(JString value)
   {
        this.secret = value;
   }
   virtual void setPassword(JString value)
   {
        this.password.set_(value);
   }
   virtual void enable()
   {
        this.setEnable(JR_lit("Yes"));
   }
   virtual void disable()
   {
        this.setEnable(JR_lit("No"));
   }
   virtual void setEnable(JString enable)
   {
        this.enable = enable;
   }
   virtual JString getUserName()
   {
        return this.userName;
   }
   virtual JString getPrefixName()
   {
        return this.prefixName;
   }
   virtual JString getFirstName()
   {
        return this.firstName;
   }
   virtual JString getLastName()
   {
        return this.lastName;
   }
   virtual JString getMiddleName()
   {
        return this.middleName;
   }
   virtual JString getSuffixName()
   {
        return this.suffixName;
   }
   virtual JString getCompany()
   {
        return this.company;
   }
   virtual JString getPositionAtCompany()
   {
        return this.positionAtCompany;
   }
   virtual JString getMainEmail()
   {
        return this.mainEmail;
   }
   virtual JString getSecondaryEmail()
   {
        return this.secondaryEmail;
   }
   virtual JString getHomePhone()
   {
        return this.homePhone;
   }
   virtual JString getCellPhone()
   {
        return this.cellPhone;
   }
   virtual JString getWorkPhone()
   {
        return this.workPhone;
   }
   virtual JString getOtherContact()
   {
        return this.otherContact;
   }
   virtual JString getElectronicContact()
   {
        return this.electronicDevice;
   }
   virtual JString getFax()
   {
        return this.fax;
   }
   virtual UserRole getRole()
   {
        return this.role;
   }
   virtual JString getPermissions()
   {
        return this.permissions;
   }
   virtual JString getEncryption()
   {
        return this.encryption;
   }
   virtual JString getSecret()
   {
        return this.secret;
   }
   virtual JString getPassword()
   {
        return this.password.get_();
   }
   virtual BasicArrayList toVector()
   {
      UserRole jtemp13;
      Long jtemp14;
        BasicArrayList values;
        UserConfigurationDomDocumentMapping userConfigurationDomDocumentMapping;
        Calendar calendar;
        JString time;
        values = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        values.add(this.userName);
        values.add(this.prefixName);
        values.add(this.firstName);
        values.add(this.lastName);
        values.add(this.middleName);
        values.add(this.suffixName);
        values.add(this.company);
        values.add(this.positionAtCompany);
        values.add(this.mainEmail);
        values.add(this.secondaryEmail);
        values.add(this.homePhone);
        values.add(this.cellPhone);
        values.add(this.workPhone);
        values.add(this.otherContact);
        values.add(this.electronicDevice);
        values.add(this.fax);
        jtemp13 = this.getRole();
        values.add(jtemp13.toString());
        userConfigurationDomDocumentMapping = (UserConfigurationDomDocumentMapping { }).jinit_UserConfigurationDomDocumentMapping_1(this.getUserConfigurationInterface());
        values.add(userConfigurationDomDocumentMapping.toDomDocumentString());
        values.add(this.permissions);
        values.addAllList(this.password.toVector(this.secret));
        values.add(this.enable);
        calendar = Calendar_getInstance();
        jtemp14 = (Long { }).jinit_Long_1(calendar.getTimeInMillis());
        time = JString_copy(jtemp14.toString());
        values.add(time);
        values.add(time);
        return values;
   }
   virtual HashMap toHashMap()
   {
      StdUtil jtemp15;
      UserRole jtemp16;
      EntryData jtemp17;
      Long jtemp18;
      EntryData jtemp19;
        HashMap values;
        UserConfigurationDomDocumentMapping userConfigurationDomDocumentMapping;
        Calendar calendar;
        JString time;
        jtemp15 = StdUtil_getInstance();
        values = jtemp15.createHashMap();
        values.put((UserData_jclinit(), UserData_USERNAME), this.userName);
        values.put((UserData_jclinit(), UserData_PREFIXNAME), this.prefixName);
        values.put((UserData_jclinit(), UserData_FIRSTNAME), this.firstName);
        values.put((UserData_jclinit(), UserData_LASTNAME), this.lastName);
        values.put((UserData_jclinit(), UserData_MIDDLENAME), this.middleName);
        values.put((UserData_jclinit(), UserData_SUFFIXNAME), this.suffixName);
        values.put((UserData_jclinit(), UserData_COMPANY), this.company);
        values.put((UserData_jclinit(), UserData_POSITIONATCOMPANY), this.positionAtCompany);
        values.put((UserData_jclinit(), UserData_MAINEMAIL), this.mainEmail);
        values.put((UserData_jclinit(), UserData_SECONDARYEMAIL), this.secondaryEmail);
        values.put((UserData_jclinit(), UserData_HOMEPHONE), this.homePhone);
        values.put((UserData_jclinit(), UserData_CELLPHONE), this.cellPhone);
        values.put((UserData_jclinit(), UserData_WORKPHONE), this.workPhone);
        values.put((UserData_jclinit(), UserData_OTHERCONTACT), this.otherContact);
        values.put((UserData_jclinit(), UserData_ELECTRONICDEVICE), this.electronicDevice);
        values.put((UserData_jclinit(), UserData_FAX), this.fax);
        if (this.getRole() != null) {
            jtemp16 = this.getRole();
            values.put((UserRoleData_jclinit(), UserRoleData_NAME).toString(), jtemp16.toString());
        }
        userConfigurationDomDocumentMapping = (UserConfigurationDomDocumentMapping { }).jinit_UserConfigurationDomDocumentMapping_1(this.getUserConfigurationInterface());
        values.put((UserData_jclinit(), UserData_CONFIGURATION), userConfigurationDomDocumentMapping.toDomDocumentString());
        values.put((UserData_jclinit(), UserData_PERMISSIONS), this.permissions);
        values.putAll(this.password.toHashMap(this.secret));
        jtemp17 = EntryData_getInstance();
        values.put(jtemp17.ENABLE, this.enable);
        calendar = Calendar_getInstance();
        jtemp18 = (Long { }).jinit_Long_1(calendar.getTimeInMillis());
        time = JString_copy(jtemp18.toString());
        jtemp19 = EntryData_getInstance();
        values.put(jtemp19.LASTMODIFIED, time);
        return values;
   }
   virtual HashMap toPasswordHashMap()
   {
        return this.password.toHashMap(this.secret);
   }
   virtual void validateSession(JObject weblisketSession)
   {
        ((void (*)(void *))JR_method(weblisketSession, "setAuthenticated_0"))(weblisketSession);
        ((void (*)(void *, void *))JR_method(weblisketSession, "setRole"))(weblisketSession, this.getRole());
        ((void (*)(void *, void *))JR_method(weblisketSession, "setUserName"))(weblisketSession, this.getUserName());
   }
   virtual void updateSession(JObject weblisketSession)
   {
   }
   virtual Boolean isSessionValid()
   {
        return true;
   }
   virtual JObject getKey()
   {
        return ((JObject)(this.userName));
   }
   virtual Document toValidationInfoDoc()
   {
        return null;
   }
   virtual Node toValidationInfoNode(Document document)
   {
        return null;
   }
   virtual JObject getUserConfigurationInterface()
   {
        return this.userConfigurationInterface;
   }
   virtual void setUserConfigurationInterface(JObject userConfigurationInterface)
   {
        this.userConfigurationInterface = userConfigurationInterface;
   }
};


void User_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


