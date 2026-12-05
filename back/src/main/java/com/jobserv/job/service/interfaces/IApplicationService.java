package com.jobserv.job.service.interfaces;

import com.jobserv.job.dto.ApplicationDTO;
import com.jobserv.job.entity.Application;

public interface IApplicationService extends
        IGetItem<Application>,
        ICollection<Application>,
        ICreate<Application, ApplicationDTO>,
        IUpdate<Application, ApplicationDTO>,
        IDelete
{
}
