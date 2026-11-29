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
// package org.allbinary.input.automation
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "JFrame"
import "InputAutomationConfigurationModuleChangeListener"
import "InputAutomationRobotChangeListener"
import "HelpSetListener"
import "LogUtil"
import "CommonStrings"
import "InputAutomationModuleConfigurations"
import "InputAutomationModuleFactoryFactory"
import "InputAutomationModuleFactoryInterface"
import "RunnableInterface"
import "HelpSet"
import "URI"
import "URL"
import "JavaHelpUtil"
import "ImageIcon"
import "HelpSetEvent"
import "InputAutomationConfigurationFactory"
import "InputAutomationClientInformationFactory"
import "List"
import "InputAutomationModuleConfiguration"
import "JListSwingWorker"
import "JDialog"
import "JLabel"
import "JTabbedPane"
import "JPanel"
import "JScrollPane"
import "JList"
import "JMenuBar"
import "JMenu"
import "JMenuItem"
import "JCheckBoxMenuItem"
import "Dimension"
import "GroupLayout"
import "WindowConstants"
import "WindowFocusListener"
import "WindowEvent"
import "FocusAdapter"
import "FocusEvent"
import "ListSelectionListener"
import "ListSelectionEvent"
import "ActionListener"
import "ActionEvent"
import "Desktop"
import "BasicTextJDialog"
import "DesktopBundle"
import "LogConfigTypeFactory"
import "AppUrlGlobals"
import "URLGLOBALS"
import "WebappClassLoaderInfo"
import "EventQueue"
import "ARunnable"
import "InputRobotFactory"
import "INPUTAUTOMATION_JFRAME"
import "InputAutomationBundleActivatorListenerInterface"
import "InputAutomationRobotChangeEvent"
import "InputAutomationConfigurationModuleChangeEvent"
import "InputAutomationConfiguration"

public class InputAutomationJFrame : JFrame
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   InputAutomationModuleConfigurations inputAutomationModuleConfigurations;
   InputAutomationModuleFactoryFactory inputAutomationModuleFactory;
   InputAutomationModuleFactoryInterface inputAutomationModuleInterface;
   JObject runnableInterface;
   Thread thread;
   HelpSet helpSet;
   URI uri;
   JMenuItem aboutJMenuItem;
   JPanel automationModuleConfigurationJPanel;
   JTabbedPane gameRobotJTabbedPane;
   JMenuItem helpJMenuItem;
   JList inputAutomationModuleJList;
   JPanel inputAutomationModuleJPanel;
   JScrollPane jScrollPane1;
   JMenuBar mainJMenuBar;
   JMenuItem modulesJMenuItem;
   JDialog noModuleSelectedJDialog;
   JLabel noModuleSelectedJLabel;
   JMenu optionsJMenu;
   JMenu processingJMenu;
   JMenuItem startJMenuItem;
   JMenuItem stopJMenuItem;
   JCheckBoxMenuItem stopOnFocusJCheckBoxMenuItem;
   JMenuItem subscriptionJMenuItem;
   JMenu toolsJMenu;
   JMenuItem updatesJMenuItem;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "InputAutomationConfigurationModuleChangeListener") || !strcmp(jname, "InputAutomationRobotChangeListener") || !strcmp(jname, "HelpSetListener") || JFrame::jimplements(jname);
   }

   void jfields_InputAutomationJFrame()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.inputAutomationModuleConfigurations = (InputAutomationModuleConfigurations { }).jinit_InputAutomationModuleConfigurations_0();
    this.uri = (URI { }).jinit_URI_1(JR_lit("http://geocities.com/allbinary/"));
   }
   InputAutomationJFrame jinit_InputAutomationJFrame_0()
   {
      JavaHelpUtil jtemp2;
      jinit_JFrame_0();
      jfields_InputAutomationJFrame();
      {
        URL url;
        ImageIcon imageIcon;
        this.initComponents();
        
        url = JR_getClass(this).getResource(JR_lit("/help/Help.hs"));
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("URL: ")), JR_ofObject(url)), this, this.commonStrings.CONSTRUCTOR);
        jtemp2 = JavaHelpUtil_getInstance();
        this.helpSet = jtemp2.getHelpSet_1_URL(url);
        
        url = JR_getClass(this).getResource(JR_lit("/resources/allbinaryicon8bit.jpg"));
        imageIcon = (ImageIcon { }).jinit_ImageIcon_1(url);
        this.setIconImage(imageIcon.getImage());
        this.init();
      }
      return this;
   }
   virtual void helpSetAdded(HelpSetEvent helpSetEvent)
   {
        this.helpSet.add(helpSetEvent.getHelpSet());
   }
   virtual void helpSetRemoved(HelpSetEvent helpSetEvent)
   {
        this.helpSet.remove(helpSetEvent.getHelpSet());
   }
   void init()
   {
        InputAutomationConfigurationFactory inputAutomationConfigurationFactory;
        List inputAutomationModuleConfigurationList;
        inputAutomationConfigurationFactory = InputAutomationConfigurationFactory_getInstance();
        inputAutomationConfigurationFactory.init(InputAutomationClientInformationFactory_getInstance());
        inputAutomationModuleConfigurationList = inputAutomationConfigurationFactory.inputAutomationConfiguration.getInputAutomationModuleConfigurationList();
        if (inputAutomationModuleConfigurationList == null) {
        } else {
            this.inputAutomationModuleConfigurations = (InputAutomationModuleConfigurations { }).jinit_InputAutomationModuleConfigurations_1(inputAutomationModuleConfigurationList);
        }
        this.inputAutomationModuleFactory = (InputAutomationModuleFactoryFactory { }).jinit_InputAutomationModuleFactoryFactory_2(this.inputAutomationModuleConfigurations, this);
        ((JListSwingWorker { }).jinit_JListSwingWorker_2(this.inputAutomationModuleJList, this.inputAutomationModuleFactory.getListModel())).execute();
        this.gameRobotJTabbedPane.setEnabledAt(1, false);
        this.gameRobotJTabbedPane.setSelectedIndex(0);
   }
   void initComponents()
   {
        GroupLayout noModuleSelectedJDialogLayout;
        GroupLayout inputAutomationModuleJPanelLayout;
        GroupLayout automationModuleConfigurationJPanelLayout;
        GroupLayout layout;
        this.noModuleSelectedJDialog = (JDialog { }).jinit_JDialog_0();
        this.noModuleSelectedJLabel = (JLabel { }).jinit_JLabel_0();
        this.gameRobotJTabbedPane = (JTabbedPane { }).jinit_JTabbedPane_0();
        this.inputAutomationModuleJPanel = (JPanel { }).jinit_JPanel_0();
        this.jScrollPane1 = (JScrollPane { }).jinit_JScrollPane_0();
        this.inputAutomationModuleJList = (JList { }).jinit_JList_0();
        this.automationModuleConfigurationJPanel = (JPanel { }).jinit_JPanel_0();
        this.mainJMenuBar = (JMenuBar { }).jinit_JMenuBar_0();
        this.processingJMenu = (JMenu { }).jinit_JMenu_0();
        this.startJMenuItem = (JMenuItem { }).jinit_JMenuItem_0();
        this.stopJMenuItem = (JMenuItem { }).jinit_JMenuItem_0();
        this.optionsJMenu = (JMenu { }).jinit_JMenu_0();
        this.stopOnFocusJCheckBoxMenuItem = (JCheckBoxMenuItem { }).jinit_JCheckBoxMenuItem_0();
        this.toolsJMenu = (JMenu { }).jinit_JMenu_0();
        this.helpJMenuItem = (JMenuItem { }).jinit_JMenuItem_0();
        this.updatesJMenuItem = (JMenuItem { }).jinit_JMenuItem_0();
        this.subscriptionJMenuItem = (JMenuItem { }).jinit_JMenuItem_0();
        this.modulesJMenuItem = (JMenuItem { }).jinit_JMenuItem_0();
        this.aboutJMenuItem = (JMenuItem { }).jinit_JMenuItem_0();
        this.noModuleSelectedJDialog.setMinimumSize((Dimension { }).jinit_Dimension_2(200, 100));
        this.noModuleSelectedJLabel.setText(JR_lit("Please Select A Module"));
        noModuleSelectedJDialogLayout = (GroupLayout { }).jinit_GroupLayout_1(this.noModuleSelectedJDialog.getContentPane());
        
        this.noModuleSelectedJDialog.getContentPane().setLayout(noModuleSelectedJDialogLayout);
        
        
        
        
        noModuleSelectedJDialogLayout.setHorizontalGroup(noModuleSelectedJDialogLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(noModuleSelectedJDialogLayout.createSequentialGroup().addContainerGap().addComponent(this.noModuleSelectedJLabel).addContainerGap(GroupLayout_DEFAULT_SIZE, (Short_jclinit(), Short_MAX_VALUE))));
        
        noModuleSelectedJDialogLayout.setVerticalGroup(noModuleSelectedJDialogLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addComponent(this.noModuleSelectedJLabel, GroupLayout_Alignment.TRAILING, GroupLayout_DEFAULT_SIZE, 48, (Short_jclinit(), Short_MAX_VALUE)));
        this.setDefaultCloseOperation(WindowConstants_EXIT_ON_CLOSE);
        this.setMinimumSize((Dimension { }).jinit_Dimension_2(325, 215));
        this.setResizable(false);
        this.addWindowFocusListener(null /* Java anonymous class of WindowFocusListener: not converted */);
        this.addFocusListener(null /* Java anonymous class of FocusAdapter: not converted */);
        this.gameRobotJTabbedPane.setMinimumSize((Dimension { }).jinit_Dimension_2(320, 200));
        this.inputAutomationModuleJList.setMinimumSize((Dimension { }).jinit_Dimension_2(200, 0));
        this.inputAutomationModuleJList.addListSelectionListener(null /* Java anonymous class of ListSelectionListener: not converted */);
        this.jScrollPane1.setViewportView(this.inputAutomationModuleJList);
        inputAutomationModuleJPanelLayout = (GroupLayout { }).jinit_GroupLayout_1(this.inputAutomationModuleJPanel);
        this.inputAutomationModuleJPanel.setLayout(inputAutomationModuleJPanelLayout);
        
        
        
        inputAutomationModuleJPanelLayout.setHorizontalGroup(inputAutomationModuleJPanelLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(inputAutomationModuleJPanelLayout.createSequentialGroup().addComponent(this.jScrollPane1, GroupLayout_PREFERRED_SIZE, 199, GroupLayout_PREFERRED_SIZE).addContainerGap(367, (Short_jclinit(), Short_MAX_VALUE))));
        
        
        
        inputAutomationModuleJPanelLayout.setVerticalGroup(inputAutomationModuleJPanelLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(inputAutomationModuleJPanelLayout.createSequentialGroup().addComponent(this.jScrollPane1, GroupLayout_PREFERRED_SIZE, 330, GroupLayout_PREFERRED_SIZE).addContainerGap(GroupLayout_DEFAULT_SIZE, (Short_jclinit(), Short_MAX_VALUE))));
        this.gameRobotJTabbedPane.addTab(JR_lit("Modules"), this.inputAutomationModuleJPanel);
        automationModuleConfigurationJPanelLayout = (GroupLayout { }).jinit_GroupLayout_1(this.automationModuleConfigurationJPanel);
        this.automationModuleConfigurationJPanel.setLayout(automationModuleConfigurationJPanelLayout);
        
        automationModuleConfigurationJPanelLayout.setHorizontalGroup(automationModuleConfigurationJPanelLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addGap(0, 566, (Short_jclinit(), Short_MAX_VALUE)));
        
        automationModuleConfigurationJPanelLayout.setVerticalGroup(automationModuleConfigurationJPanelLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addGap(0, 334, (Short_jclinit(), Short_MAX_VALUE)));
        this.gameRobotJTabbedPane.addTab(JR_lit("Configuration"), this.automationModuleConfigurationJPanel);
        this.processingJMenu.setText(JR_lit("Processing"));
        this.processingJMenu.setToolTipText(JR_lit("Set module processing state"));
        this.startJMenuItem.setText(this.commonStrings.START);
        this.startJMenuItem.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.processingJMenu.add(this.startJMenuItem);
        this.stopJMenuItem.setText(JR_lit("Stop"));
        this.stopJMenuItem.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.processingJMenu.add(this.stopJMenuItem);
        this.mainJMenuBar.add(this.processingJMenu);
        this.optionsJMenu.setText(JR_lit("Options"));
        this.optionsJMenu.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.stopOnFocusJCheckBoxMenuItem.setSelected(true);
        this.stopOnFocusJCheckBoxMenuItem.setEnabled(false);
        this.stopOnFocusJCheckBoxMenuItem.setLabel(JR_lit("Stop Module On Focus"));
        this.stopOnFocusJCheckBoxMenuItem.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.optionsJMenu.add(this.stopOnFocusJCheckBoxMenuItem);
        this.mainJMenuBar.add(this.optionsJMenu);
        this.toolsJMenu.setText(JR_lit("Help"));
        this.helpJMenuItem.setText(JR_lit("Help"));
        this.helpJMenuItem.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.toolsJMenu.add(this.helpJMenuItem);
        this.updatesJMenuItem.setText(JR_lit("Updates"));
        this.updatesJMenuItem.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.toolsJMenu.add(this.updatesJMenuItem);
        this.subscriptionJMenuItem.setText(JR_lit("Subscription"));
        this.subscriptionJMenuItem.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.toolsJMenu.add(this.subscriptionJMenuItem);
        this.modulesJMenuItem.setText(JR_lit("Module Manager"));
        this.modulesJMenuItem.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.toolsJMenu.add(this.modulesJMenuItem);
        this.aboutJMenuItem.setText(JR_lit("About"));
        this.aboutJMenuItem.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.toolsJMenu.add(this.aboutJMenuItem);
        this.mainJMenuBar.add(this.toolsJMenu);
        this.setJMenuBar(this.mainJMenuBar);
        layout = (GroupLayout { }).jinit_GroupLayout_1(this.getContentPane());
        
        this.getContentPane().setLayout(layout);
        
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addComponent(this.gameRobotJTabbedPane, GroupLayout_Alignment.TRAILING, GroupLayout_DEFAULT_SIZE, 571, (Short_jclinit(), Short_MAX_VALUE)));
        
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addComponent(this.gameRobotJTabbedPane, GroupLayout_Alignment.TRAILING, GroupLayout_DEFAULT_SIZE, 359, (Short_jclinit(), Short_MAX_VALUE)));
        this.pack();
   }
   void subscriptionJMenuItemActionPerformed(ActionEvent evt)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            
            Desktop_getDesktop().browse(this.uri);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("subscriptionJMenuItemActionPerformed"), e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   void updatesJMenuItemActionPerformed(ActionEvent evt)
   {
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            
            Desktop_getDesktop().browse(this.uri);
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("updatesJMenuItemActionPerformed"), e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   void aboutJMenuItemActionPerformed(ActionEvent evt)
   {
        JDialog textJDialog;
        textJDialog = (BasicTextJDialog { }).jinit_BasicTextJDialog_1(JR_lit("Copyright (c) 2002-2007 AllBinary"));
        textJDialog.setVisible(true);
        textJDialog.setLocationRelativeTo(this);
   }
   void modulesJMenuItemActionPerformed(ActionEvent evt)
   {
      DesktopBundle jtemp23;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            jtemp23 = (DesktopBundle { }).jinit_DesktopBundle_0();
            jtemp23.start();
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("modulesJMenuItemActionPerformed"), e);
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   void helpJMenuItemActionPerformed(ActionEvent evt)
   {
      JavaHelpUtil jtemp24;
        jtemp24 = JavaHelpUtil_getInstance();
        jtemp24.show(this.helpSet);
   }
   void stopOnFocusJCheckBoxMenuItemActionPerformed(ActionEvent evt)
   {
   }
   void optionsJMenuActionPerformed(ActionEvent evt)
   {
   }
   void formWindowLostFocus(WindowEvent evt)
   {
        this.logUtil.putF(JR_lit("Nothing"), this, JR_lit("focusLost"));
   }
   void formWindowGainedFocus(WindowEvent evt)
   {
        if (this.stopOnFocusJCheckBoxMenuItem.isSelected()) {
            this.logUtil.putF(JR_lit("Stopping"), this, JR_lit("focusGained"));
            if (this.runnableInterface != null) {
                ((void (*)(void *, bool))JR_method(this.runnableInterface, "setRunning"))(this.runnableInterface, false);
            }
        }
   }
   void formFocusLost(FocusEvent evt)
   {
   }
   void formFocusGained(FocusEvent evt)
   {
   }
   void inputAutomationModuleJListValueChanged(ListSelectionEvent evt)
   {
      JPanel jtemp25;
      JPanel jtemp26;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            JString gameAutomationRobotModuleNameString;
            gameAutomationRobotModuleNameString = ((JString)(this.inputAutomationModuleJList.getSelectedValue()));
            if (gameAutomationRobotModuleNameString != null) {
                GroupLayout layout;
                this.inputAutomationModuleInterface = this.inputAutomationModuleFactory.getInstance1(gameAutomationRobotModuleNameString);
                jtemp25 = this.getAutomationModuleConfigurationJPanel();
                jtemp25.removeAll();
                jtemp26 = this.getAutomationModuleConfigurationJPanel();
                layout = ((GroupLayout)(jtemp26.getLayout()));
                
                
                layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGap(0, 395, (Short_jclinit(), Short_MAX_VALUE)).addComponent(this.inputAutomationModuleInterface.getConfigurationJPanel(), GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE));
                
                
                layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGap(0, 256, (Short_jclinit(), Short_MAX_VALUE)).addComponent(this.inputAutomationModuleInterface.getConfigurationJPanel(), GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE));
                this.gameRobotJTabbedPane.setEnabledAt(1, true);
                this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Setting Module: ")), JR_ofString(gameAutomationRobotModuleNameString))), JR_ofString(JR_lit(" and Configuration JPanel"))), this, JR_lit("gameAutomationRobotModuleJListValueChanged"));
            } else {
                this.logUtil.putF(JR_lit("Module name was null"), this, JR_lit("gameAutomationRobotModuleJListValueChanged"));
                this.gameRobotJTabbedPane.setEnabledAt(1, false);
            }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("gameAutomationRobotModuleJListValueChanged"), e);
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   void stopJMenuItemActionPerformed(ActionEvent evt)
   {
        if (this.runnableInterface != null) {
            ((void (*)(void *, bool))JR_method(this.runnableInterface, "setRunning"))(this.runnableInterface, false);
        } else {
            this.noModuleSelectedJDialog.setVisible(true);
            this.noModuleSelectedJDialog.setLocationRelativeTo(this);
        }
   }
   void startJMenuItemActionPerformed(ActionEvent evt)
   {
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            this.logUtil.putF(JR_lit("Starting"), this, JR_lit("startJMenuItemActionPerformed"));
            if (this.inputAutomationModuleInterface != null) {
                this.runnableInterface = this.inputAutomationModuleInterface.getInstance();
                if (this.runnableInterface != null) {
                    this.thread = (Thread { }).jinit_Thread_1_Runnable(this.runnableInterface);
                    this.thread.setPriority((Thread_jclinit(), Thread_MIN_PRIORITY) + 1);
                    this.thread.start();
                } else {
                    this.logUtil.putF(JR_lit("Runnnable was null"), this, JR_lit("startJMenuItemActionPerformed"));
                    this.noModuleSelectedJDialog.setVisible(true);
                    this.noModuleSelectedJDialog.setLocationRelativeTo(this);
                }
            } else {
                this.logUtil.putF(JR_lit("InputAutomationModuleInterface was null"), this, JR_lit("startJMenuItemActionPerformed"));
                this.noModuleSelectedJDialog.setVisible(true);
                this.noModuleSelectedJDialog.setLocationRelativeTo(this);
            }
            JR_pop(&jtry5);
            } else {
            Throwable jcaught5 = jtry5.exception;
            if (JR_isA(jcaught5, class(Exception))) {
            Exception e = (Exception)jcaught5;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("startJMenuItemActionPerformed"), e);
            }
            else jrethrow5 = jcaught5;
            }
            if (jrethrow5 != null) JR_throw(jrethrow5);
        }
   }
   virtual JPanel getAutomationModuleConfigurationJPanel()
   {
        return this.automationModuleConfigurationJPanel;
   }
   virtual void setAutomationModuleConfigurationJPanel(JPanel automationModuleConfigurationJPanel)
   {
        this.automationModuleConfigurationJPanel = automationModuleConfigurationJPanel;
   }
   virtual void onAdd(InputAutomationRobotChangeEvent inputAutomationRobotChangeEvent)
   {
      InputRobotFactory jtemp33;
        {
            JR_Frame jtry7;
            Throwable jrethrow7 = null;
            JR_push(&jtry7);
            if (setjmp(jtry7.buf) == 0) {
            this.logUtil.putF(this.commonStrings.START, this, JR_lit("onAdd"));
            
            jtemp33 = InputRobotFactory_getInstance();
            jtemp33.add(inputAutomationRobotChangeEvent.getInputAutomationRobotInterfaceWrapper().getInputRobotInterface());
            JR_pop(&jtry7);
            } else {
            Throwable jcaught7 = jtry7.exception;
            if (JR_isA(jcaught7, class(Exception))) {
            Exception e = (Exception)jcaught7;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("onAdd"), e);
            }
            else jrethrow7 = jcaught7;
            }
            if (jrethrow7 != null) JR_throw(jrethrow7);
        }
   }
   virtual void onRemove(InputAutomationRobotChangeEvent inputAutomationRobotChangeEvent)
   {
      InputRobotFactory jtemp35;
        {
            JR_Frame jtry8;
            Throwable jrethrow8 = null;
            JR_push(&jtry8);
            if (setjmp(jtry8.buf) == 0) {
            this.logUtil.putF(this.commonStrings.START, this, JR_lit("onRemove"));
            
            jtemp35 = InputRobotFactory_getInstance();
            jtemp35.add(inputAutomationRobotChangeEvent.getInputAutomationRobotInterfaceWrapper().getInputRobotInterface());
            JR_pop(&jtry8);
            } else {
            Throwable jcaught8 = jtry8.exception;
            if (JR_isA(jcaught8, class(Exception))) {
            Exception e = (Exception)jcaught8;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("onRemove"), e);
            }
            else jrethrow8 = jcaught8;
            }
            if (jrethrow8 != null) JR_throw(jrethrow8);
        }
   }
   virtual void onAdd(InputAutomationConfigurationModuleChangeEvent inputAutomationConfigurationChangeEvent)
   {
        {
            JR_Frame jtry9;
            Throwable jrethrow9 = null;
            JR_push(&jtry9);
            if (setjmp(jtry9.buf) == 0) {
            this.logUtil.putF(this.commonStrings.START, this, JR_lit("onAdd"));
            this.inputAutomationModuleConfigurations.add(inputAutomationConfigurationChangeEvent.getInputAutomationModuleConfiguration());
            this.init();
            JR_pop(&jtry9);
            } else {
            Throwable jcaught9 = jtry9.exception;
            if (JR_isA(jcaught9, class(Exception))) {
            Exception e = (Exception)jcaught9;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("onAdd"), e);
            }
            else jrethrow9 = jcaught9;
            }
            if (jrethrow9 != null) JR_throw(jrethrow9);
        }
   }
   virtual void onRemove(InputAutomationConfigurationModuleChangeEvent inputAutomationConfigurationChangeEvent)
   {
      InputAutomationConfigurationFactory jtemp37;
        {
            JR_Frame jtry10;
            Throwable jrethrow10 = null;
            JR_push(&jtry10);
            if (setjmp(jtry10.buf) == 0) {
            InputAutomationConfiguration inputAutomationConfiguration;
            List inputAutomationModuleConfigurationList;
            InputAutomationModuleConfigurations inputAutomationModuleConfigurations;
            this.logUtil.putF(this.commonStrings.START, this, JR_lit("onRemove"));
            jtemp37 = InputAutomationConfigurationFactory_getInstance();
            inputAutomationConfiguration = jtemp37.inputAutomationConfiguration;
            inputAutomationModuleConfigurationList = inputAutomationConfiguration.getInputAutomationModuleConfigurationList();
            if (inputAutomationModuleConfigurationList == null) {
                LogUtil logUtil;
                CommonStrings commonStrings;
                logUtil = LogUtil_getInstance();
                commonStrings = CommonStrings_getInstance();
                logUtil.putF(JR_concat(JR_ofString(JR_lit("inputAutomationModuleConfigurationList: ")), JR_ofObject(inputAutomationModuleConfigurationList)), this, commonStrings.INIT);
                JR_throw((Exception { }).jinit_Exception_0());
            }
            inputAutomationModuleConfigurations = (InputAutomationModuleConfigurations { }).jinit_InputAutomationModuleConfigurations_1(inputAutomationConfiguration.getInputAutomationModuleConfigurationList());
            inputAutomationModuleConfigurations.remove(inputAutomationConfigurationChangeEvent.getInputAutomationModuleConfiguration());
            this.init();
            JR_pop(&jtry10);
            } else {
            Throwable jcaught10 = jtry10.exception;
            if (JR_isA(jcaught10, class(Exception))) {
            Exception e = (Exception)jcaught10;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("onRemove"), e);
            }
            else jrethrow10 = jcaught10;
            }
            if (jrethrow10 != null) JR_throw(jrethrow10);
        }
   }
};

InputAutomationJFrame InputAutomationJFrame_INPUTAUTOMATION_JFRAME = null;

void InputAutomationJFrame_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

InputAutomationJFrame InputAutomationJFrame_getInstance()
{
        return InputAutomationJFrame_INPUTAUTOMATION_JFRAME;
}

void InputAutomationJFrame_destroy()
{
        InputAutomationJFrame_INPUTAUTOMATION_JFRAME.setVisible(false);
}

void InputAutomationJFrame_create(JObject inputAutomationBundleActivatorListenerInterface)
{
        AppUrlGlobals appUrlGlobals;
        LogConfigTypeFactory_getInstance();
        appUrlGlobals = (AppUrlGlobals { }).jinit_AppUrlGlobals_0();
        appUrlGlobals.setWebappPath(JR_lit("G:/mnt/bc/mydev/work_automation/automation/run/"));
        URLGLOBALS_init(appUrlGlobals);
        
        WebappClassLoaderInfo_setLoader(JR_getClass(appUrlGlobals).getClassLoader());
        EventQueue_invokeLater(null /* Java anonymous class of ARunnable: not converted */);
}

void InputAutomationJFrame_main_(JString * args)
{
        InputAutomationJFrame_create(null);
}


