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
// package org.allbinary.logic.communication.http.request.session
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HttpSession"
import "PageContext"
import "HttpServletRequest"
import "BasicUserRoleData"
import "BasicUserRole"
import "UserData"
import "PaymentGatewayData"
import "WeblisketSessionData"
import "BooleanFactory"
import "StoreFrontData"
import "GLOBALS2"

public class BasicWeblisketSession : JObject
{
public:
   HttpSession session;
   PageContext pageContext;
   BasicWeblisketSession jinit_BasicWeblisketSession_1(PageContext pageContext)
   {
      jinit_JObject_0();
      {
        HttpServletRequest request;
        this.pageContext = pageContext;
        request = ((HttpServletRequest)(pageContext.getRequest()));
        this.session = request.getSession(true);
      }
      return this;
   }
   virtual void setRole(BasicUserRole aRole)
   {
        this.session.setAttribute((BasicUserRoleData_jclinit(), BasicUserRoleData_NAME).toString(), aRole);
   }
   virtual BasicUserRole getRole()
   {
        return ((BasicUserRole)(this.session.getAttribute((BasicUserRoleData_jclinit(), BasicUserRoleData_NAME).toString())));
   }
   virtual void setPassword(JString password)
   {
        this.session.setAttribute((UserData_jclinit(), UserData_PASSWORD), password);
   }
   virtual void setUserName(JString userName)
   {
        this.session.setAttribute((UserData_jclinit(), UserData_USERNAME), userName);
   }
   virtual void setPaymentMethod(JString value)
   {
        this.session.setAttribute((PaymentGatewayData_jclinit(), PaymentGatewayData_NAME).toString(), value);
   }
   virtual void setAuthenticated_0()
   {
      BooleanFactory jtemp1;
        jtemp1 = BooleanFactory_getInstance();
        this.session.setAttribute((WeblisketSessionData_jclinit(), WeblisketSessionData_AUTHENTICATED), jtemp1.TRUE_STRING);
   }
   virtual void setAttempts(Integer value)
   {
        this.session.setAttribute((WeblisketSessionData_jclinit(), WeblisketSessionData_ATTEMPTS), value);
   }
   virtual void setTimeout(JString value)
   {
        this.session.setAttribute((WeblisketSessionData_jclinit(), WeblisketSessionData_TIMEOUT), value);
   }
   virtual void setStoreName(JString value)
   {
      StoreFrontData jtemp2;
        jtemp2 = StoreFrontData_getInstance();
        this.session.setAttribute(jtemp2.NAME, value);
   }
   virtual JString getWebAppPath()
   {
        return ((JString)(this.session.getAttribute((GLOBALS2_jclinit(), GLOBALS2_WEBAPPPATH))));
   }
   virtual JString getUserName()
   {
        return ((JString)(this.session.getAttribute((UserData_jclinit(), UserData_USERNAME))));
   }
   virtual JString getPassword()
   {
        return ((JString)(this.session.getAttribute((UserData_jclinit(), UserData_PASSWORD))));
   }
   virtual JString getPaymentMethod()
   {
        return ((JString)(this.session.getAttribute((PaymentGatewayData_jclinit(), PaymentGatewayData_NAME).toString())));
   }
   virtual JString getAuthentication()
   {
        return ((JString)(this.session.getAttribute((WeblisketSessionData_jclinit(), WeblisketSessionData_AUTHENTICATED))));
   }
   virtual Integer getAttempts()
   {
        return ((Integer)(this.session.getAttribute((WeblisketSessionData_jclinit(), WeblisketSessionData_ATTEMPTS))));
   }
   virtual JString getTimeout()
   {
        return ((JString)(this.session.getAttribute((WeblisketSessionData_jclinit(), WeblisketSessionData_TIMEOUT))));
   }
   virtual JString getStoreName()
   {
      StoreFrontData jtemp3;
        jtemp3 = StoreFrontData_getInstance();
        return ((JString)(this.session.getAttribute(jtemp3.NAME)));
   }
   virtual void setAuthenticated_1(bool value)
   {
      BooleanFactory jtemp4;
        jtemp4 = BooleanFactory_getInstance();
        this.session.setAttribute((WeblisketSessionData_jclinit(), WeblisketSessionData_AUTHENTICATED), jtemp4.FALSE_STRING);
   }
   virtual void clear()
   {
        this.session.removeAttribute((WeblisketSessionData_jclinit(), WeblisketSessionData_AUTHENTICATED));
        this.session.removeAttribute((WeblisketSessionData_jclinit(), WeblisketSessionData_TIMEOUT));
        this.session.removeAttribute((BasicUserRoleData_jclinit(), BasicUserRoleData_NAME).toString());
        this.session.removeAttribute((UserData_jclinit(), UserData_USERNAME));
   }
   virtual int64 getCreationTime()
   {
        return this.session.getCreationTime();
   }
   virtual int64 getLastAccessedTime()
   {
        int64 lastAccessedTime;
        lastAccessedTime = this.session.getLastAccessedTime();
        return lastAccessedTime;
   }
};


void BasicWeblisketSession_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


