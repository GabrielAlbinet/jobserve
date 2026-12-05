package com.jobserv.job.service.interfaces;

import com.jobserv.job.dto.UserDTO;
import com.jobserv.job.dto.UserPostDTO;
import com.jobserv.job.entity.User;

public interface IUserService extends
        IGetItem<User>,
        ICreate<User, UserDTO>,
        IUpdate<User, UserPostDTO>,
        IDelete
{
}
